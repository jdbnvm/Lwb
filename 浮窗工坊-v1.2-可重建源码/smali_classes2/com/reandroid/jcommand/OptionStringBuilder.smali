.class public Lcom/reandroid/jcommand/OptionStringBuilder;
.super Ljava/lang/Object;
.source "OptionStringBuilder.java"


# instance fields
.field private mLastArgs:Ljava/lang/reflect/Field;

.field private final optionArgFieldsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private final optionObject:Ljava/lang/Object;

.field private final twoColumnTable:Lcom/reandroid/jcommand/utils/TwoColumnTable;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionObject:Ljava/lang/Object;

    .line 41
    new-instance p1, Lcom/reandroid/jcommand/utils/TwoColumnTable;

    invoke-direct {p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;-><init>()V

    iput-object p1, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->twoColumnTable:Lcom/reandroid/jcommand/utils/TwoColumnTable;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionArgFieldsList:Ljava/util/List;

    .line 43
    const-string p0, " = "

    invoke-virtual {p1, p0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setColumnSeparator(Ljava/lang/String;)V

    return-void
.end method

.method private buildArray(Z)[Ljava/lang/String;
    .locals 6

    .line 116
    invoke-direct {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->listFields()V

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    iget-object v1, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionArgFieldsList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    .line 119
    invoke-static {v2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->getArgName(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 123
    invoke-direct {p0, v2}, Lcom/reandroid/jcommand/OptionStringBuilder;->getFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 127
    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_3

    .line 128
    check-cast v4, Ljava/util/Collection;

    .line 129
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 133
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz p1, :cond_2

    .line 135
    invoke-static {v4}, Lcom/reandroid/jcommand/utils/CommandUtil;->quoteString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 137
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 141
    :cond_3
    invoke-static {v2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->isFlagArg(Ljava/lang/reflect/Field;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 142
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 143
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 146
    :cond_4
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_5

    .line 149
    invoke-static {v2}, Lcom/reandroid/jcommand/utils/CommandUtil;->quoteString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 151
    :cond_5
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    const/4 p0, 0x0

    .line 155
    new-array p0, p0, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private buildTableRows()V
    .locals 6

    .line 86
    invoke-direct {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->listFields()V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v0

    .line 88
    iget-object v1, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionArgFieldsList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    .line 89
    invoke-static {v2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->getArgName(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 93
    invoke-direct {p0, v2}, Lcom/reandroid/jcommand/OptionStringBuilder;->getFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 97
    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_2

    .line 98
    check-cast v4, Ljava/util/Collection;

    .line 99
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 103
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/jcommand/utils/CommandUtil;->quoteString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    goto :goto_1

    .line 106
    :cond_2
    invoke-static {v2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->isFlagArg(Ljava/lang/reflect/Field;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 107
    :cond_3
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/jcommand/utils/CommandUtil;->quoteString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addRow(Ljava/lang/Object;Ljava/lang/Object;)Lcom/reandroid/jcommand/utils/SpreadSheet$Row;

    goto :goto_0

    .line 111
    :cond_4
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->addLine()V

    return-void
.end method

.method private getFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x1

    .line 159
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 160
    iget-object p0, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionObject:Ljava/lang/Object;

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private listFields()V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionArgFieldsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->mLastArgs:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/jcommand/OptionStringBuilder;->listFields(Ljava/lang/Class;)V

    :cond_0
    return-void
.end method

.method private listFields(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 171
    invoke-static {p1}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listInstanceFields(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 172
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Field;

    .line 173
    const-class v1, Lcom/reandroid/jcommand/annotations/OptionArg;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    if-nez v1, :cond_1

    const-class v1, Lcom/reandroid/jcommand/annotations/ChoiceArg;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    if-nez v1, :cond_1

    .line 176
    const-class v1, Lcom/reandroid/jcommand/annotations/LastArgs;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    check-cast v1, Lcom/reandroid/jcommand/annotations/LastArgs;

    if-eqz v1, :cond_0

    .line 178
    iput-object v0, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->mLastArgs:Ljava/lang/reflect/Field;

    goto :goto_0

    .line 174
    :cond_1
    iget-object v1, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->optionArgFieldsList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public buildCommandArg()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    .line 73
    invoke-direct {p0, v0}, Lcom/reandroid/jcommand/OptionStringBuilder;->buildArray(Z)[Ljava/lang/String;

    move-result-object p0

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 75
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    if-eqz v2, :cond_0

    const/16 v3, 0x20

    .line 78
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 80
    :cond_0
    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 82
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public buildTable()Ljava/lang/String;
    .locals 3

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->clear()V

    .line 67
    invoke-direct {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->buildTableRows()V

    .line 68
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->getSpreadSheet()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/jcommand/utils/SpreadSheet;->setIndent(II)V

    .line 69
    invoke-virtual {v0}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->buildTable()Lcom/reandroid/jcommand/utils/SpreadSheet;

    move-result-object p0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/jcommand/utils/SpreadSheet;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/jcommand/OptionStringBuilder;->twoColumnTable:Lcom/reandroid/jcommand/utils/TwoColumnTable;

    return-object p0
.end method

.method public setColumnSeparator(Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setColumnSeparator(Ljava/lang/String;)V

    return-void
.end method

.method public setDrawBorder(Z)V
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setDrawBorder(Z)V

    return-void
.end method

.method public setMaxWidth(I)V
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setMaxWidth(I)V

    return-void
.end method

.method public setTab2(Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->getTable()Lcom/reandroid/jcommand/utils/TwoColumnTable;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/utils/TwoColumnTable;->setTab2(Ljava/lang/String;)V

    return-void
.end method
