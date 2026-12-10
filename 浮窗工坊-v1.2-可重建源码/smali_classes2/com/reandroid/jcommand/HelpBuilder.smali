.class public abstract Lcom/reandroid/jcommand/HelpBuilder;
.super Ljava/lang/Object;
.source "HelpBuilder.java"


# instance fields
.field private footers:[Ljava/lang/String;

.field private final stringResource:Lcom/reandroid/jcommand/CommandStringResource;

.field private final twoColumnTable:Lcom/reandroid/jcommand/utils/TwoColumnTable;


# direct methods
.method public constructor <init>(Lcom/reandroid/jcommand/CommandStringResource;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    .line 32
    invoke-static {}, Lcom/reandroid/jcommand/HelpBuilder;->defaultStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object p1

    .line 34
    :cond_0
    iput-object p1, p0, Lcom/reandroid/jcommand/HelpBuilder;->stringResource:Lcom/reandroid/jcommand/CommandStringResource;

    .line 35
    new-instance p1, Lcom/reandroid/jcommand/utils/TwoColumnTable;

    invoke-direct {p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;-><init>()V

    iput-object p1, p0, Lcom/reandroid/jcommand/HelpBuilder;->twoColumnTable:Lcom/reandroid/jcommand/utils/TwoColumnTable;

    return-void
.end method

.method public static defaultStringResource()Lcom/reandroid/jcommand/CommandStringResource;
    .locals 3

    .line 107
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 108
    sget-object v1, Lcom/reandroid/jcommand/CommandStrings;->title_commands:Ljava/lang/String;

    const-string v2, "Commands:"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v1, Lcom/reandroid/jcommand/CommandStrings;->title_options:Ljava/lang/String;

    const-string v2, "Options:"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v1, Lcom/reandroid/jcommand/CommandStrings;->title_flags:Ljava/lang/String;

    const-string v2, "Flags:"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v1, Lcom/reandroid/jcommand/CommandStrings;->title_usage:Ljava/lang/String;

    const-string v2, "Usage:"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v1, Lcom/reandroid/jcommand/CommandStrings;->title_example:Ljava/lang/String;

    const-string v2, "Examples:"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v1, Lcom/reandroid/jcommand/CommandStrings;->title_notes:Ljava/lang/String;

    const-string v2, "Notes:"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    new-instance v1, Lcom/reandroid/jcommand/HelpBuilder$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/reandroid/jcommand/HelpBuilder$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    return-object v1
.end method

.method static synthetic lambda$defaultStringResource$0(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 115
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    return-object p0
.end method


# virtual methods
.method protected appendFooters()V
    .locals 6

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getFooters()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 83
    array-length v1, v0

    if-eqz v1, :cond_0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 89
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v0, v4

    .line 90
    invoke-interface {v1, v5}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    move-result-object v5

    .line 91
    invoke-virtual {v5, v3}, Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;->setHorizontalIndent(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public appendLines(Z[Ljava/lang/String;)V
    .locals 4

    if-eqz p2, :cond_2

    .line 65
    array-length v0, p2

    if-eqz v0, :cond_2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getStringResource()Lcom/reandroid/jcommand/CommandStringResource;

    move-result-object v0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    .line 71
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p2, v2

    .line 72
    invoke-interface {v0, v3}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz p1, :cond_0

    .line 74
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRowTabbed(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    goto :goto_1

    .line 76
    :cond_0
    invoke-virtual {p0, v3}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addMergedRow(Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$MergedCells;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 79
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addSeparator()V

    :cond_2
    return-void
.end method

.method public build()Ljava/lang/String;
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public abstract buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;
.end method

.method public getFooters()[Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/reandroid/jcommand/HelpBuilder;->footers:[Ljava/lang/String;

    return-object p0
.end method

.method public getStringResource()Lcom/reandroid/jcommand/CommandStringResource;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/reandroid/jcommand/HelpBuilder;->stringResource:Lcom/reandroid/jcommand/CommandStringResource;

    return-object p0
.end method

.method public getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/reandroid/jcommand/HelpBuilder;->twoColumnTable:Lcom/reandroid/jcommand/utils/TwoColumnTable;

    return-object p0
.end method

.method public reset()V
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->clear()V

    return-void
.end method

.method public setColumnSeparator(Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setColumnSeparator(Ljava/lang/String;)V

    return-void
.end method

.method public setDrawBorder(Z)V
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setDrawBorder(Z)V

    return-void
.end method

.method public varargs setFooters([Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/reandroid/jcommand/HelpBuilder;->footers:[Ljava/lang/String;

    return-void
.end method

.method public setMaxWidth(I)V
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setMaxWidth(I)V

    return-void
.end method

.method public setTab2(Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/jcommand/HelpBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setTab2(Ljava/lang/String;)V

    return-void
.end method
