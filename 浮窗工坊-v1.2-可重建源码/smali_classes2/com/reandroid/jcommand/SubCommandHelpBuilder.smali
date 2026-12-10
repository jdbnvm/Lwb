.class public Lcom/reandroid/jcommand/SubCommandHelpBuilder;
.super Lcom/reandroid/jcommand/HelpBuilder;
.source "SubCommandHelpBuilder.java"


# instance fields
.field private final choiceArgList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/ChoiceArg;",
            ">;"
        }
    .end annotation
.end field

.field private final commandOptions:Lcom/reandroid/jcommand/annotations/CommandOptions;

.field private final lastArgs:Lcom/reandroid/jcommand/annotations/LastArgs;

.field private final optionArgList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/OptionArg;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/jcommand/CommandStringResource;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/jcommand/CommandStringResource;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/HelpBuilder;-><init>(Lcom/reandroid/jcommand/CommandStringResource;)V

    .line 38
    const-class p1, Lcom/reandroid/jcommand/annotations/CommandOptions;

    invoke-virtual {p2, p1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/reandroid/jcommand/annotations/CommandOptions;

    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->commandOptions:Lcom/reandroid/jcommand/annotations/CommandOptions;

    .line 39
    invoke-static {p2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listOptionArgs(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->optionArgList:Ljava/util/List;

    .line 40
    invoke-static {p2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listChoiceArgs(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->choiceArgList:Ljava/util/List;

    .line 41
    invoke-static {p2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->getLastArgs(Ljava/lang/Class;)Lcom/reandroid/jcommand/annotations/LastArgs;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->lastArgs:Lcom/reandroid/jcommand/annotations/LastArgs;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, v0, p1}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;-><init>(Lcom/reandroid/jcommand/CommandStringResource;Ljava/lang/Class;)V

    return-void
.end method

.method private appendChoiceArgs()V
    .locals 12

    .line 90
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->choiceArgList:Ljava/util/List;

    .line 91
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v1

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v2

    .line 98
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->optionArgList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 99
    sget-object p0, Lcom/reandroid/jcommand/CommandStrings;->title_options:Ljava/lang/String;

    invoke-interface {v1, p0}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 101
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p0, :cond_2

    .line 103
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/jcommand/annotations/ChoiceArg;

    .line 104
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    invoke-interface {v5}, Lcom/reandroid/jcommand/annotations/ChoiceArg;->name()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    invoke-interface {v5}, Lcom/reandroid/jcommand/annotations/ChoiceArg;->alternates()[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    move v9, v3

    :goto_1
    if-ge v9, v8, :cond_1

    aget-object v10, v7, v9

    .line 107
    const-string v11, " | "

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 110
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Lcom/reandroid/jcommand/annotations/ChoiceArg;->description()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 111
    invoke-interface {v5}, Lcom/reandroid/jcommand/annotations/ChoiceArg;->values()[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/reandroid/jcommand/utils/CommandUtil;->asString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 112
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6, v5}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private appendDescription()V
    .locals 2

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v0

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v1

    .line 177
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 179
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->commandOptions:Lcom/reandroid/jcommand/annotations/CommandOptions;

    if-nez p0, :cond_0

    return-void

    .line 183
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/jcommand/annotations/CommandOptions;->description()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 184
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    return-void
.end method

.method private appendExamples()V
    .locals 7

    .line 116
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->commandOptions:Lcom/reandroid/jcommand/annotations/CommandOptions;

    if-eqz v0, :cond_0

    .line 120
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/CommandOptions;->examples()[Ljava/lang/String;

    move-result-object v0

    .line 121
    array-length v1, v0

    if-eqz v1, :cond_0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v2

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 129
    sget-object v3, Lcom/reandroid/jcommand/CommandStrings;->title_example:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ")  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v3, v0, v3

    invoke-interface {v2, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 132
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRowTabbed(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move v3, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private appendNotes()V
    .locals 7

    .line 136
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->commandOptions:Lcom/reandroid/jcommand/annotations/CommandOptions;

    if-eqz v0, :cond_0

    .line 140
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/CommandOptions;->notes()[Ljava/lang/String;

    move-result-object v0

    .line 141
    array-length v1, v0

    if-eqz v1, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v2

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 149
    sget-object v3, Lcom/reandroid/jcommand/CommandStrings;->title_notes:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 151
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ")  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v3, v0, v3

    invoke-interface {v2, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 152
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRowTabbed(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move v3, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private appendOptionArgs(Ljava/util/List;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/OptionArg;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 67
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 70
    invoke-static {p1}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->sortOptionArgList(Ljava/util/List;)V

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 76
    invoke-interface {v0, p2}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 77
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_1

    .line 79
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/jcommand/annotations/OptionArg;

    .line 80
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 81
    invoke-interface {v3}, Lcom/reandroid/jcommand/annotations/OptionArg;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-interface {v3}, Lcom/reandroid/jcommand/annotations/OptionArg;->alternates()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v7, v1

    :goto_1
    if-ge v7, v6, :cond_0

    aget-object v8, v5, v7

    .line 83
    const-string v9, " | "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 86
    :cond_0
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3}, Lcom/reandroid/jcommand/annotations/OptionArg;->description()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v4, v3}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private appendUsage()V
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->commandOptions:Lcom/reandroid/jcommand/annotations/CommandOptions;

    if-eqz v0, :cond_0

    .line 160
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/CommandOptions;->usage()Ljava/lang/String;

    move-result-object v1

    .line 161
    invoke-static {v1}, Lcom/reandroid/jcommand/utils/CommandUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    return-void

    .line 165
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v1

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 169
    sget-object v2, Lcom/reandroid/jcommand/CommandStrings;->title_usage:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 170
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/CommandOptions;->usage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRowTabbed(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    return-void
.end method

.method private getFlagList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/OptionArg;",
            ">;"
        }
    .end annotation

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 198
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->optionArgList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/annotations/OptionArg;

    .line 199
    invoke-interface {v1}, Lcom/reandroid/jcommand/annotations/OptionArg;->flag()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 200
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getOptionArgList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/OptionArg;",
            ">;"
        }
    .end annotation

    .line 188
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 189
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->optionArgList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/annotations/OptionArg;

    .line 190
    invoke-interface {v1}, Lcom/reandroid/jcommand/annotations/OptionArg;->flag()Z

    move-result v2

    if-nez v2, :cond_0

    .line 191
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static sortOptionArgList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/OptionArg;",
            ">;)V"
        }
    .end annotation

    .line 206
    new-instance v0, Lcom/reandroid/jcommand/SubCommandHelpBuilder$1;

    invoke-direct {v0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder$1;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 3

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->reset()V

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v0

    .line 55
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->appendDescription()V

    .line 56
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->appendUsage()V

    .line 57
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getOptionArgList()Ljava/util/List;

    move-result-object v1

    sget-object v2, Lcom/reandroid/jcommand/CommandStrings;->title_options:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->appendOptionArgs(Ljava/util/List;Ljava/lang/String;)V

    .line 58
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->appendChoiceArgs()V

    .line 59
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->getFlagList()Ljava/util/List;

    move-result-object v1

    sget-object v2, Lcom/reandroid/jcommand/CommandStrings;->title_flags:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->appendOptionArgs(Ljava/util/List;Ljava/lang/String;)V

    .line 60
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->appendExamples()V

    .line 61
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 62
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->appendNotes()V

    .line 63
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    return-object p0
.end method
