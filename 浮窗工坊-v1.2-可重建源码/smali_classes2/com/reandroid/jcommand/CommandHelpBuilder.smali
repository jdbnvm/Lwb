.class public Lcom/reandroid/jcommand/CommandHelpBuilder;
.super Lcom/reandroid/jcommand/HelpBuilder;
.source "CommandHelpBuilder.java"


# instance fields
.field private mainCommand:Lcom/reandroid/jcommand/annotations/MainCommand;

.field private final mainCommandClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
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

    .line 34
    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/HelpBuilder;-><init>(Lcom/reandroid/jcommand/CommandStringResource;)V

    if-eqz p2, :cond_0

    .line 38
    iput-object p2, p0, Lcom/reandroid/jcommand/CommandHelpBuilder;->mainCommandClass:Ljava/lang/Class;

    return-void

    .line 36
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null MainCommand"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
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

    .line 41
    invoke-direct {p0, v0, p1}, Lcom/reandroid/jcommand/CommandHelpBuilder;-><init>(Lcom/reandroid/jcommand/CommandStringResource;Ljava/lang/Class;)V

    return-void
.end method

.method private appendCommandOptions()V
    .locals 4

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getCommandOptions()Ljava/util/List;

    move-result-object v0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v2

    sget-object v3, Lcom/reandroid/jcommand/CommandStrings;->title_commands:Ljava/lang/String;

    .line 79
    invoke-interface {v2, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 78
    invoke-virtual {v1, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 81
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/jcommand/annotations/CommandOptions;

    .line 82
    invoke-direct {p0, v2}, Lcom/reandroid/jcommand/CommandHelpBuilder;->appendCommandOptions(Lcom/reandroid/jcommand/annotations/CommandOptions;)V

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    return-void
.end method

.method private appendCommandOptions(Lcom/reandroid/jcommand/annotations/CommandOptions;)V
    .locals 7

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v0

    .line 88
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 89
    invoke-interface {p1}, Lcom/reandroid/jcommand/annotations/CommandOptions;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-interface {p1}, Lcom/reandroid/jcommand/annotations/CommandOptions;->alternates()[Ljava/lang/String;

    move-result-object v2

    .line 91
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 92
    const-string v6, " | "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 95
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/jcommand/annotations/CommandOptions;->description()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 95
    invoke-virtual {v0, v1, p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    return-void
.end method

.method private appendOtherOption(Lcom/reandroid/jcommand/annotations/OtherOption;)V
    .locals 6

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v0

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 117
    invoke-interface {p1}, Lcom/reandroid/jcommand/annotations/OtherOption;->names()[Ljava/lang/String;

    move-result-object v2

    .line 118
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    if-eqz v4, :cond_0

    .line 121
    const-string v5, " | "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    :cond_0
    aget-object v5, v2, v4

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 125
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/jcommand/annotations/OtherOption;->description()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 125
    invoke-virtual {v0, v1, p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    return-void
.end method

.method private appendOtherOptions()V
    .locals 4

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getOtherOptions()Ljava/util/List;

    move-result-object v0

    .line 101
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v2

    sget-object v3, Lcom/reandroid/jcommand/CommandStrings;->title_other_options:Ljava/lang/String;

    .line 107
    invoke-interface {v2, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 106
    invoke-virtual {v1, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 109
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/jcommand/annotations/OtherOption;

    .line 110
    invoke-direct {p0, v2}, Lcom/reandroid/jcommand/CommandHelpBuilder;->appendOtherOption(Lcom/reandroid/jcommand/annotations/OtherOption;)V

    goto :goto_0

    .line 112
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    return-void
.end method

.method private appendUsageLines()V
    .locals 5

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getMainCommand()Lcom/reandroid/jcommand/annotations/MainCommand;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 133
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/MainCommand;->usages()[Ljava/lang/String;

    move-result-object v0

    .line 134
    array-length v1, v0

    if-nez v1, :cond_1

    :cond_0
    return-void

    .line 137
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v1

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 142
    sget-object v2, Lcom/reandroid/jcommand/CommandStrings;->title_usage:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    .line 144
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 145
    invoke-interface {v1, v4}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRowTabbed(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 147
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    return-void
.end method


# virtual methods
.method public buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;
    .locals 2

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->reset()V

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getMainCommand()Lcom/reandroid/jcommand/annotations/MainCommand;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/MainCommand;->headers()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->appendLines(Z[Ljava/lang/String;)V

    .line 49
    invoke-direct {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->appendUsageLines()V

    .line 50
    invoke-direct {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->appendCommandOptions()V

    .line 51
    invoke-direct {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->appendOtherOptions()V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->appendFooters()V

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    return-object p0
.end method

.method public getCommandOptions()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/CommandOptions;",
            ">;"
        }
    .end annotation

    .line 151
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->getMainCommand()Lcom/reandroid/jcommand/annotations/MainCommand;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/jcommand/annotations/MainCommand;->options()[Ljava/lang/Class;

    move-result-object p0

    .line 153
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 154
    const-class v4, Lcom/reandroid/jcommand/annotations/CommandOptions;

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    check-cast v4, Lcom/reandroid/jcommand/annotations/CommandOptions;

    if-eqz v4, :cond_0

    .line 159
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 156
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid option class: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', should annotate CommandOptions"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-object v0
.end method

.method public getMainCommand()Lcom/reandroid/jcommand/annotations/MainCommand;
    .locals 3

    .line 61
    iget-object v0, p0, Lcom/reandroid/jcommand/CommandHelpBuilder;->mainCommand:Lcom/reandroid/jcommand/annotations/MainCommand;

    if-nez v0, :cond_1

    .line 63
    iget-object v0, p0, Lcom/reandroid/jcommand/CommandHelpBuilder;->mainCommandClass:Ljava/lang/Class;

    const-class v1, Lcom/reandroid/jcommand/annotations/MainCommand;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/annotations/MainCommand;

    if-eqz v0, :cond_0

    .line 68
    iput-object v0, p0, Lcom/reandroid/jcommand/CommandHelpBuilder;->mainCommand:Lcom/reandroid/jcommand/annotations/MainCommand;

    return-object v0

    .line 65
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Class not annotated with MainCommand: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/jcommand/CommandHelpBuilder;->mainCommandClass:Ljava/lang/Class;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-object v0
.end method

.method public getOtherOptions()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/jcommand/annotations/OtherOption;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object p0, p0, Lcom/reandroid/jcommand/CommandHelpBuilder;->mainCommandClass:Ljava/lang/Class;

    invoke-static {p0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listOtherOptions(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
