.class public Lcom/reandroid/jcommand/SubCommandParser;
.super Ljava/lang/Object;
.source "SubCommandParser.java"


# instance fields
.field private final choiceOptionFieldsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private final mArgs:[Ljava/lang/String;

.field private mIndex:I

.field private mLastArgs:Ljava/lang/reflect/Field;

.field private mObj:Ljava/lang/Object;

.field private final mParsedFields:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private final optionFieldsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandParser;->mArgs:[Ljava/lang/String;

    .line 43
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandParser;->optionFieldsMap:Ljava/util/Map;

    .line 44
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandParser;->choiceOptionFieldsMap:Ljava/util/Map;

    .line 45
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandParser;->mParsedFields:Ljava/util/Set;

    return-void
.end method

.method private addParsed(Ljava/lang/reflect/Field;Ljava/lang/String;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mParsedFields:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p0

    const-class p1, Ljava/util/Collection;

    invoke-static {p0, p1}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->isInstanceClass(Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 83
    :cond_0
    new-instance p0, Lcom/reandroid/jcommand/exceptions/DuplicateOptionException;

    invoke-direct {p0, p2}, Lcom/reandroid/jcommand/exceptions/DuplicateOptionException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 86
    :cond_1
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mParsedFields:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->optionFieldsMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 212
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->choiceOptionFieldsMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Field;

    return-object p0

    :cond_0
    return-object v0
.end method

.method private mapFields(Ljava/lang/Class;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 179
    invoke-static {p1}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listInstanceFields(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 180
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->optionFieldsMap:Ljava/util/Map;

    .line 181
    iget-object v1, p0, Lcom/reandroid/jcommand/SubCommandParser;->choiceOptionFieldsMap:Ljava/util/Map;

    .line 182
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    .line 183
    invoke-static {v2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listNames(Ljava/lang/reflect/Field;)Ljava/util/List;

    move-result-object v3

    .line 184
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "\'"

    const-string v7, "\', \'"

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 185
    invoke-direct {p0, v5}, Lcom/reandroid/jcommand/SubCommandParser;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    if-nez v8, :cond_3

    .line 190
    const-class v6, Lcom/reandroid/jcommand/annotations/OptionArg;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 191
    invoke-interface {v0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    :cond_2
    const-class v6, Lcom/reandroid/jcommand/annotations/ChoiceArg;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 194
    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 187
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Duplicate fields: \'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 197
    :cond_4
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 198
    const-class v3, Lcom/reandroid/jcommand/annotations/LastArgs;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v3

    check-cast v3, Lcom/reandroid/jcommand/annotations/LastArgs;

    if-eqz v3, :cond_0

    .line 200
    iget-object v3, p0, Lcom/reandroid/jcommand/SubCommandParser;->mLastArgs:Ljava/lang/reflect/Field;

    if-nez v3, :cond_5

    .line 204
    iput-object v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mLastArgs:Ljava/lang/reflect/Field;

    goto :goto_0

    .line 201
    :cond_5
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Duplicate LastArgs: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mLastArgs:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    return-void
.end method

.method public static parse(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 217
    new-instance v0, Lcom/reandroid/jcommand/SubCommandParser;

    invoke-direct {v0, p1}, Lcom/reandroid/jcommand/SubCommandParser;-><init>([Ljava/lang/String;)V

    .line 218
    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/SubCommandParser;->parse(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/Object;[Ljava/lang/String;)V
    .locals 1

    .line 221
    new-instance v0, Lcom/reandroid/jcommand/SubCommandParser;

    invoke-direct {v0, p1}, Lcom/reandroid/jcommand/SubCommandParser;-><init>([Ljava/lang/String;)V

    .line 222
    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/SubCommandParser;->parse(Ljava/lang/Object;)V

    return-void
.end method

.method private parseArgs()V
    .locals 4

    .line 58
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mArgs:[Ljava/lang/String;

    .line 59
    array-length v1, v0

    const/4 v2, 0x0

    .line 60
    :goto_0
    iput v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    iget v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    if-ge v2, v1, :cond_3

    .line 61
    aget-object v2, v0, v2

    .line 62
    iget-object v3, p0, Lcom/reandroid/jcommand/SubCommandParser;->optionFieldsMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    if-nez v3, :cond_0

    .line 64
    iget-object v3, p0, Lcom/reandroid/jcommand/SubCommandParser;->choiceOptionFieldsMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_0

    .line 66
    invoke-direct {p0, v3}, Lcom/reandroid/jcommand/SubCommandParser;->parseChoiceOptionField(Ljava/lang/reflect/Field;)V

    goto :goto_1

    :cond_0
    if-nez v3, :cond_2

    .line 71
    iget-object v3, p0, Lcom/reandroid/jcommand/SubCommandParser;->mLastArgs:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_1

    .line 74
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandParser;->parseLastArgs()V

    goto :goto_1

    .line 72
    :cond_1
    new-instance p0, Lcom/reandroid/jcommand/exceptions/UnknownOptionException;

    invoke-direct {p0, v2}, Lcom/reandroid/jcommand/exceptions/UnknownOptionException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 77
    :cond_2
    invoke-direct {p0, v3}, Lcom/reandroid/jcommand/SubCommandParser;->parseOptionField(Ljava/lang/reflect/Field;)V

    .line 60
    :goto_1
    iget v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private parseChoiceOptionField(Ljava/lang/reflect/Field;)V
    .locals 5

    .line 133
    const-class v0, Lcom/reandroid/jcommand/annotations/ChoiceArg;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/annotations/ChoiceArg;

    .line 134
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/ChoiceArg;->name()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/reandroid/jcommand/SubCommandParser;->addParsed(Ljava/lang/reflect/Field;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 135
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 136
    iget v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    .line 137
    iget-object v3, p0, Lcom/reandroid/jcommand/SubCommandParser;->mArgs:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_3

    .line 140
    aget-object v1, v3, v2

    .line 141
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/ChoiceArg;->values()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/reandroid/jcommand/utils/CommandUtil;->containsIgnoreCase([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 144
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    .line 145
    const-class v2, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 146
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mObj:Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setObject(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;)V

    return-void

    .line 147
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->isEnum()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 148
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mObj:Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setEnum(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 150
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported choice field type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 142
    :cond_2
    new-instance p0, Lcom/reandroid/jcommand/exceptions/UnknownOptionException;

    invoke-direct {p0, v1}, Lcom/reandroid/jcommand/exceptions/UnknownOptionException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 138
    :cond_3
    new-instance p1, Lcom/reandroid/jcommand/exceptions/MissingValueException;

    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mArgs:[Ljava/lang/String;

    iget p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    sub-int/2addr p0, v1

    aget-object p0, v0, p0

    invoke-direct {p1, p0}, Lcom/reandroid/jcommand/exceptions/MissingValueException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private parseLastArgs()V
    .locals 5

    .line 155
    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mLastArgs:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    .line 156
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 159
    :try_start_0
    iget-object v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mObj:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    if-nez v2, :cond_1

    .line 161
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    .line 162
    const-class v3, Ljava/util/List;

    invoke-static {v2, v3}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->isInstanceClass(Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 163
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    .line 165
    :cond_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 167
    :goto_0
    iget-object v3, p0, Lcom/reandroid/jcommand/SubCommandParser;->mObj:Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    :cond_1
    iget v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    .line 173
    :goto_1
    iget v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    iget-object v3, p0, Lcom/reandroid/jcommand/SubCommandParser;->mArgs:[Ljava/lang/String;

    array-length v4, v3

    if-ge v0, v4, :cond_2

    .line 174
    aget-object v0, v3, v0

    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 175
    iget v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    goto :goto_1

    :cond_2
    return-void

    :catch_0
    move-exception p0

    .line 170
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private parseOptionField(Ljava/lang/reflect/Field;)V
    .locals 4

    .line 90
    const-class v0, Lcom/reandroid/jcommand/annotations/OptionArg;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/reandroid/jcommand/annotations/OptionArg;

    .line 91
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/OptionArg;->name()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/reandroid/jcommand/SubCommandParser;->addParsed(Ljava/lang/reflect/Field;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 92
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 93
    invoke-interface {v0}, Lcom/reandroid/jcommand/annotations/OptionArg;->flag()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 94
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mObj:Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setBoolean(Ljava/lang/Object;Ljava/lang/reflect/Field;Z)V

    return-void

    .line 97
    :cond_0
    iget v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    .line 98
    iget-object v2, p0, Lcom/reandroid/jcommand/SubCommandParser;->mArgs:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_c

    .line 101
    aget-object v0, v2, v0

    .line 102
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    .line 103
    iget-object p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mObj:Ljava/lang/Object;

    .line 104
    const-class v2, Ljava/util/Collection;

    invoke-static {v1, v2}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->isInstanceClass(Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 105
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setCollection(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 108
    :cond_1
    const-class v2, Ljava/lang/String;

    if-ne v1, v2, :cond_2

    .line 109
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setObject(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;)V

    return-void

    .line 110
    :cond_2
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_3

    .line 111
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setInt(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 112
    :cond_3
    const-class v2, Ljava/lang/Integer;

    if-ne v1, v2, :cond_4

    .line 113
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setIntObject(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 114
    :cond_4
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_5

    .line 115
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setLong(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 116
    :cond_5
    const-class v2, Ljava/lang/Long;

    if-ne v1, v2, :cond_6

    .line 117
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setLongObject(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 118
    :cond_6
    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_7

    .line 119
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setDouble(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 120
    :cond_7
    const-class v2, Ljava/lang/Double;

    if-ne v1, v2, :cond_8

    .line 121
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setDoubleObject(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 122
    :cond_8
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_9

    .line 123
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setBoolean(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 124
    :cond_9
    const-class v2, Ljava/lang/Boolean;

    if-ne v1, v2, :cond_a

    .line 125
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setBooleanObject(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 126
    :cond_a
    const-class v2, Ljava/io/File;

    if-ne v1, v2, :cond_b

    .line 127
    invoke-static {p0, p1, v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->setFile(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/String;)V

    return-void

    .line 129
    :cond_b
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported field type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 99
    :cond_c
    new-instance p1, Lcom/reandroid/jcommand/exceptions/MissingValueException;

    iget-object v0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mArgs:[Ljava/lang/String;

    iget p0, p0, Lcom/reandroid/jcommand/SubCommandParser;->mIndex:I

    sub-int/2addr p0, v1

    aget-object p0, v0, p0

    invoke-direct {p1, p0}, Lcom/reandroid/jcommand/exceptions/MissingValueException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public parse(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 48
    invoke-static {p1}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->createNew(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 49
    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/SubCommandParser;->parse(Ljava/lang/Object;)V

    return-object p1
.end method

.method public parse(Ljava/lang/Object;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/reandroid/jcommand/SubCommandParser;->mObj:Ljava/lang/Object;

    .line 54
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/jcommand/SubCommandParser;->mapFields(Ljava/lang/Class;)V

    .line 55
    invoke-direct {p0}, Lcom/reandroid/jcommand/SubCommandParser;->parseArgs()V

    return-void
.end method
