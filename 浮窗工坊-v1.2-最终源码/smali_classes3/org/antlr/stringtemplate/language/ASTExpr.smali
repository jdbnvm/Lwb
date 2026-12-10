.class public Lorg/antlr/stringtemplate/language/ASTExpr;
.super Lorg/antlr/stringtemplate/language/Expr;
.source "ASTExpr.java"


# static fields
.field public static final DEFAULT_ATTRIBUTE_NAME:Ljava/lang/String; = "it"

.field public static final DEFAULT_ATTRIBUTE_NAME_DEPRECATED:Ljava/lang/String; = "attr"

.field public static final DEFAULT_INDEX0_VARIABLE_NAME:Ljava/lang/String; = "i0"

.field public static final DEFAULT_INDEX_VARIABLE_NAME:Ljava/lang/String; = "i"

.field public static final DEFAULT_MAP_KEY_NAME:Ljava/lang/String; = "key"

.field public static final DEFAULT_MAP_VALUE_NAME:Ljava/lang/String; = "_default_"

.field public static final EMPTY_OPTION:Ljava/lang/String; = "empty expr option"

.field public static final MAP_KEY_VALUE:Lorg/antlr/stringtemplate/StringTemplate;

.field public static final MISSING:I = -0x1

.field static synthetic class$java$lang$String:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$StringTemplate:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$StringTemplate$Aggregate:Ljava/lang/Class;

.field public static final defaultOptionValues:Ljava/util/Map;

.field public static final supportedOptions:Ljava/util/Set;


# instance fields
.field exprTree:Lantlr/collections/AST;

.field formatString:Ljava/lang/String;

.field nullValue:Ljava/lang/String;

.field options:Ljava/util/Map;

.field separatorString:Ljava/lang/String;

.field wrapString:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 57
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/language/ASTExpr;->MAP_KEY_VALUE:Lorg/antlr/stringtemplate/StringTemplate;

    .line 64
    new-instance v0, Lorg/antlr/stringtemplate/language/ASTExpr$1;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/language/ASTExpr$1;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/language/ASTExpr;->defaultOptionValues:Ljava/util/Map;

    .line 72
    new-instance v0, Lorg/antlr/stringtemplate/language/ASTExpr$2;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/language/ASTExpr$2;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/language/ASTExpr;->supportedOptions:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;Lantlr/collections/AST;Ljava/util/Map;)V
    .locals 0

    .line 113
    invoke-direct {p0, p1}, Lorg/antlr/stringtemplate/language/Expr;-><init>(Lorg/antlr/stringtemplate/StringTemplate;)V

    const/4 p1, 0x0

    .line 91
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->wrapString:Ljava/lang/String;

    .line 101
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->nullValue:Ljava/lang/String;

    .line 107
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->separatorString:Ljava/lang/String;

    .line 110
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->formatString:Ljava/lang/String;

    .line 114
    iput-object p2, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    .line 115
    iput-object p3, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->options:Ljava/util/Map;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 430
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-direct {v0}, Ljava/lang/NoClassDefFoundError;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/NoClassDefFoundError;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    throw p0
.end method

.method protected static convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 951
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_0

    .line 952
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    .line 954
    :cond_0
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 955
    move-object v0, p0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    .line 957
    :cond_1
    instance-of v0, p0, Ljava/util/Iterator;

    if-eqz v0, :cond_2

    .line 958
    move-object v0, p0

    check-cast v0, Ljava/util/Iterator;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_3

    return-object p0

    :cond_3
    return-object v0
.end method

.method protected static convertAnythingToIterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 2

    .line 968
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_0

    .line 969
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    .line 971
    :cond_0
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 972
    move-object v0, p0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    .line 974
    :cond_1
    instance-of v0, p0, Ljava/util/Iterator;

    if-eqz v0, :cond_2

    .line 975
    move-object v0, p0

    check-cast v0, Ljava/util/Iterator;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_3

    .line 978
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;-><init>(I)V

    .line 979
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 980
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method public static convertArrayToList(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 940
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 941
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 942
    new-instance v0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;

    invoke-direct {v0, p0}, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;-><init>(Ljava/lang/Object;)V

    return-object v0

    .line 944
    :cond_1
    check-cast p0, [Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    :cond_2
    return-object p0
.end method


# virtual methods
.method protected accessField(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    const/4 p0, 0x1

    .line 547
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 552
    :catch_0
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    if-nez p2, :cond_1

    return-object p1

    .line 625
    :cond_1
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public applyListOfAlternatingTemplates(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    if-eqz p2, :cond_a

    if-eqz v1, :cond_a

    .line 283
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-eqz v3, :cond_a

    .line 291
    invoke-static/range {p2 .. p2}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertArrayToList(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 292
    invoke-static {v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 294
    instance-of v4, v3, Ljava/util/Iterator;

    const-string v5, "i0"

    const-string v6, "i"

    const-string v7, "attr"

    const-string v8, "it"

    const-string v9, "anonymous"

    const/4 v11, 0x0

    if-eqz v4, :cond_7

    .line 296
    new-instance v4, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;

    invoke-direct {v4}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;-><init>()V

    .line 297
    check-cast v3, Ljava/util/Iterator;

    move v12, v11

    .line 299
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    .line 300
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_1

    .line 302
    iget-object v13, v0, Lorg/antlr/stringtemplate/language/ASTExpr;->nullValue:Ljava/lang/String;

    if-eqz v13, :cond_0

    .line 307
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v14

    rem-int v14, v12, v14

    .line 308
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/antlr/stringtemplate/StringTemplate;

    .line 313
    invoke-virtual {v14}, Lorg/antlr/stringtemplate/StringTemplate;->getArgumentsAST()Lorg/antlr/stringtemplate/language/StringTemplateAST;

    move-result-object v15

    .line 314
    invoke-virtual {v14}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v14

    move-object/from16 v2, p1

    .line 315
    invoke-virtual {v14, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 316
    invoke-virtual {v14, v15}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentsAST(Lorg/antlr/stringtemplate/language/StringTemplateAST;)V

    .line 317
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 318
    invoke-virtual {v14}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v17

    .line 319
    invoke-virtual {v14}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v10

    if-ne v10, v9, :cond_2

    const/4 v10, 0x1

    goto :goto_1

    :cond_2
    move v10, v11

    .line 321
    :goto_1
    invoke-virtual {v0, v14, v15, v13}, Lorg/antlr/stringtemplate/language/ASTExpr;->setSoleFormalArgumentToIthValue(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;Ljava/lang/Object;)V

    if-eqz v10, :cond_3

    if-eqz v17, :cond_3

    .line 323
    invoke-interface/range {v17 .. v17}, Ljava/util/Map;->size()I

    move-result v10

    if-gtz v10, :cond_4

    .line 324
    :cond_3
    invoke-interface {v15, v8, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    invoke-interface {v15, v7, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    :cond_4
    new-instance v10, Ljava/lang/Integer;

    add-int/lit8 v13, v12, 0x1

    invoke-direct {v10, v13}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v15, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    new-instance v10, Ljava/lang/Integer;

    invoke-direct {v10, v12}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v15, v5, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    invoke-virtual {v14, v15}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentContext(Ljava/util/Map;)V

    .line 330
    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateArguments(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 336
    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v12, v13

    goto :goto_0

    :cond_5
    const/16 v16, 0x0

    .line 339
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_6

    return-object v16

    :cond_6
    return-object v4

    .line 350
    :cond_7
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplate;

    .line 351
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 352
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v4

    .line 353
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getArgumentsAST()Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 354
    invoke-virtual {v0, v1, v2, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->setSoleFormalArgumentToIthValue(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;Ljava/lang/Object;)V

    .line 355
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v10

    if-ne v10, v9, :cond_8

    if-eqz v4, :cond_8

    .line 358
    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    if-gtz v4, :cond_9

    .line 359
    :cond_8
    invoke-interface {v2, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    invoke-interface {v2, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    :cond_9
    new-instance v3, Ljava/lang/Integer;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v2, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, v11}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v2, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    invoke-virtual {v1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentContext(Ljava/util/Map;)V

    .line 365
    invoke-virtual {v0, v1}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateArguments(Lorg/antlr/stringtemplate/StringTemplate;)V

    return-object v1

    :cond_a
    const/16 v16, 0x0

    return-object v16
.end method

.method public applyTemplateToListOfAttributes(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/List;Lorg/antlr/stringtemplate/StringTemplate;)Ljava/lang/Object;
    .locals 9

    const/4 p0, 0x0

    if-eqz p2, :cond_7

    if-eqz p3, :cond_7

    .line 206
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_7

    .line 211
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 214
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 215
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 217
    invoke-static {v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingToIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v3

    .line 218
    invoke-interface {p2, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 222
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    .line 225
    invoke-virtual {p3}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 226
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v4

    if-eqz v4, :cond_6

    .line 231
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object p0

    .line 232
    array-length v4, p0

    if-eq v4, v2, :cond_2

    .line 233
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "number of arguments "

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v4, " mismatch between attribute list and anonymous template in context "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    .line 237
    array-length v3, p0

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 239
    new-array v3, v2, [Ljava/lang/Object;

    .line 240
    invoke-static {p0, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :cond_2
    move-object v3, p0

    :goto_1
    move p0, v1

    .line 249
    :goto_2
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    move v5, v1

    move v6, v5

    :goto_3
    if-ge v5, v2, :cond_4

    .line 254
    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Iterator;

    if-eqz v7, :cond_3

    .line 255
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 256
    aget-object v8, v3, v5

    check-cast v8, Ljava/lang/String;

    .line 257
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 258
    invoke-interface {v4, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_3
    add-int/lit8 v6, v6, 0x1

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_4
    if-ne v6, v2, :cond_5

    return-object v0

    .line 267
    :cond_5
    new-instance v5, Ljava/lang/Integer;

    add-int/lit8 v6, p0, 0x1

    invoke-direct {v5, v6}, Ljava/lang/Integer;-><init>(I)V

    const-string v7, "i"

    invoke-interface {v4, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    new-instance v5, Ljava/lang/Integer;

    invoke-direct {v5, p0}, Ljava/lang/Integer;-><init>(I)V

    const-string p0, "i0"

    invoke-interface {v4, p0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    invoke-virtual {p3}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    .line 270
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 271
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentContext(Ljava/util/Map;)V

    .line 272
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p0, v6

    goto :goto_2

    .line 227
    :cond_6
    new-instance p2, Ljava/lang/StringBuffer;

    const-string p3, "missing arguments in anonymous template in context "

    invoke-direct {p2, p3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    :cond_7
    return-object p0
.end method

.method protected evaluateArguments(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 5

    .line 884
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getArgumentsAST()Lorg/antlr/stringtemplate/language/StringTemplateAST;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 885
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 895
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstance()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    .line 896
    new-instance v2, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    const-string v4, ""

    invoke-direct {v2, v3, v4}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    .line 897
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, "<invoke "

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v4, " arg context>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    .line 898
    invoke-virtual {v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 899
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getArgumentContext()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentContext(Ljava/util/Map;)V

    .line 901
    new-instance v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p0, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplateWriter;)V

    .line 913
    :try_start_0
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getArgumentContext()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v1, v0, p1, p0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->argList(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    .line 914
    invoke-virtual {p1, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentContext(Ljava/util/Map;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 917
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "can\'t evaluate tree: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->toStringList()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public evaluateExpression(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 854
    :cond_0
    instance-of v0, p2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_1

    .line 855
    check-cast p2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 857
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 858
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;

    move-result-object v1

    .line 861
    new-instance v2, Lorg/antlr/stringtemplate/language/ActionEvaluator;

    invoke-direct {v2, p1, p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplateWriter;)V

    .line 864
    :try_start_0
    invoke-virtual {v2, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->action(Lantlr/collections/AST;)I
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 867
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "can\'t evaluate tree: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    invoke-interface {p0}, Lantlr/collections/AST;->toStringList()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 870
    :goto_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 874
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public first(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 993
    :cond_0
    invoke-static {p1}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 994
    instance-of v0, p0, Ljava/util/Iterator;

    if-eqz v0, :cond_1

    .line 995
    check-cast p0, Ljava/util/Iterator;

    .line 996
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 997
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1
.end method

.method public getAST()Lantlr/collections/AST;
    .locals 0

    .line 120
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    return-object p0
.end method

.method protected getMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 1

    const/4 p0, 0x0

    .line 571
    :try_start_0
    move-object v0, p0

    check-cast v0, [Ljava/lang/Class;

    invoke-virtual {p1, p2, p0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method public getObjectProperty(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    .line 417
    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->rawGetObjectProperty(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 420
    invoke-static {p0}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertArrayToList(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOption(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 1139
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->options:Ljava/util/Map;

    if-eqz p0, :cond_1

    .line 1140
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1141
    const-string v0, "empty expr option"

    if-ne p0, v0, :cond_0

    .line 1142
    sget-object p0, Lorg/antlr/stringtemplate/language/ASTExpr;->defaultOptionValues:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTemplateInclude(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Lorg/antlr/stringtemplate/language/StringTemplateAST;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    .line 637
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    .line 638
    invoke-virtual {v0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getEmbeddedInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    if-nez v0, :cond_0

    .line 640
    new-instance p0, Ljava/lang/StringBuffer;

    const-string p3, "cannot make embedded instance of "

    invoke-direct {p0, p3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p2, " in template "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 644
    :cond_0
    invoke-virtual {v0, p3}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentsAST(Lorg/antlr/stringtemplate/language/StringTemplateAST;)V

    .line 645
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateArguments(Lorg/antlr/stringtemplate/StringTemplate;)V

    return-object v0
.end method

.method protected handleExprOptions(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 3

    const/4 v0, 0x0

    .line 165
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->formatString:Ljava/lang/String;

    .line 166
    const-string v0, "wrap"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getOption(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateExpression(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->wrapString:Ljava/lang/String;

    .line 170
    :cond_0
    const-string v0, "null"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getOption(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_1

    .line 172
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateExpression(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->nullValue:Ljava/lang/String;

    .line 174
    :cond_1
    const-string v0, "separator"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getOption(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_2

    .line 176
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateExpression(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->separatorString:Ljava/lang/String;

    .line 179
    :cond_2
    const-string v0, "format"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getOption(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_3

    .line 182
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateExpression(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->formatString:Ljava/lang/String;

    .line 186
    :cond_3
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->options:Ljava/util/Map;

    if-eqz p0, :cond_5

    .line 187
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 188
    :cond_4
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 189
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 190
    sget-object v1, Lorg/antlr/stringtemplate/language/ASTExpr;->supportedOptions:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 191
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "ignoring unsupported option: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->warning(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    return-void
.end method

.method protected invokeMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    const/4 p0, 0x1

    .line 559
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 p0, 0x0

    .line 564
    move-object p3, p0

    check-cast p3, [Ljava/lang/Object;

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public last(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1043
    :cond_0
    invoke-static {p1}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1044
    instance-of v0, p0, Ljava/util/Iterator;

    if-eqz v0, :cond_1

    .line 1045
    check-cast p0, Ljava/util/Iterator;

    .line 1046
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1047
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public length(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const/4 p0, 0x0

    if-nez p1, :cond_0

    .line 1097
    new-instance p1, Ljava/lang/Integer;

    invoke-direct {p1, p0}, Ljava/lang/Integer;-><init>(I)V

    return-object p1

    .line 1100
    :cond_0
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 1101
    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p0

    goto :goto_1

    .line 1103
    :cond_1
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_2

    .line 1104
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p0

    goto :goto_1

    .line 1106
    :cond_2
    instance-of v0, p1, [Ljava/lang/Object;

    if-eqz v0, :cond_3

    .line 1107
    check-cast p1, [Ljava/lang/Object;

    move-object p0, p1

    check-cast p0, [Ljava/lang/Object;

    .line 1108
    array-length p0, p1

    goto :goto_1

    .line 1110
    :cond_3
    instance-of v0, p1, [I

    if-eqz v0, :cond_4

    .line 1111
    check-cast p1, [I

    move-object p0, p1

    check-cast p0, [I

    .line 1112
    array-length p0, p1

    goto :goto_1

    .line 1114
    :cond_4
    instance-of v0, p1, [J

    if-eqz v0, :cond_5

    .line 1115
    check-cast p1, [J

    move-object p0, p1

    check-cast p0, [J

    .line 1116
    array-length p0, p1

    goto :goto_1

    .line 1118
    :cond_5
    instance-of v0, p1, [F

    if-eqz v0, :cond_6

    .line 1119
    check-cast p1, [F

    move-object p0, p1

    check-cast p0, [F

    .line 1120
    array-length p0, p1

    goto :goto_1

    .line 1122
    :cond_6
    instance-of v0, p1, [D

    if-eqz v0, :cond_7

    .line 1123
    check-cast p1, [D

    move-object p0, p1

    check-cast p0, [D

    .line 1124
    array-length p0, p1

    goto :goto_1

    .line 1126
    :cond_7
    instance-of v0, p1, Ljava/util/Iterator;

    if-eqz v0, :cond_8

    .line 1127
    check-cast p1, Ljava/util/Iterator;

    .line 1129
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1130
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_8
    const/4 p0, 0x1

    .line 1134
    :cond_9
    :goto_1
    new-instance p1, Ljava/lang/Integer;

    invoke-direct {p1, p0}, Ljava/lang/Integer;-><init>(I)V

    return-object p1
.end method

.method protected rawGetObjectProperty(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    const-string v0, "Can\'t access property "

    .line 425
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 430
    sget-object v2, Lorg/antlr/stringtemplate/language/ASTExpr;->class$org$antlr$stringtemplate$StringTemplate$Aggregate:Ljava/lang/Class;

    if-nez v2, :cond_0

    const-string v2, "org.antlr.stringtemplate.StringTemplate$Aggregate"

    invoke-static {v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/antlr/stringtemplate/language/ASTExpr;->class$org$antlr$stringtemplate$StringTemplate$Aggregate:Ljava/lang/Class;

    :cond_0
    if-ne v1, v2, :cond_1

    .line 431
    check-cast p3, Ljava/lang/String;

    .line 432
    check-cast p2, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;

    invoke-virtual {p2, p3}, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 439
    :cond_1
    sget-object v2, Lorg/antlr/stringtemplate/language/ASTExpr;->class$org$antlr$stringtemplate$StringTemplate:Ljava/lang/Class;

    if-nez v2, :cond_2

    const-string v2, "org.antlr.stringtemplate.StringTemplate"

    invoke-static {v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/antlr/stringtemplate/language/ASTExpr;->class$org$antlr$stringtemplate$StringTemplate:Ljava/lang/Class;

    :cond_2
    if-ne v1, v2, :cond_3

    .line 440
    move-object v2, p2

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/StringTemplate;->getAttributes()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 442
    check-cast p3, Ljava/lang/String;

    .line 443
    invoke-interface {v2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 450
    :cond_3
    instance-of v2, p2, Ljava/util/Map;

    const/4 v3, 0x0

    if-eqz v2, :cond_a

    .line 451
    check-cast p2, Ljava/util/Map;

    .line 452
    const-string p0, "keys"

    invoke-virtual {p3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 453
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    goto :goto_0

    .line 455
    :cond_4
    const-string p0, "values"

    invoke-virtual {p3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 456
    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    goto :goto_0

    .line 458
    :cond_5
    invoke-interface {p2, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 459
    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_0

    .line 461
    :cond_6
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 463
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_0

    .line 466
    :cond_7
    const-string p0, "_default_"

    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 467
    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 470
    :cond_8
    :goto_0
    sget-object p0, Lorg/antlr/stringtemplate/language/ASTExpr;->MAP_KEY_VALUE:Lorg/antlr/stringtemplate/StringTemplate;

    if-ne v3, p0, :cond_9

    return-object p3

    :cond_9
    return-object v3

    .line 504
    :cond_a
    check-cast p3, Ljava/lang/String;

    .line 505
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {p3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 507
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "get"

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v1, v4}, Lorg/antlr/stringtemplate/language/ASTExpr;->getMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v4

    if-nez v4, :cond_b

    .line 509
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "is"

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v1, v4}, Lorg/antlr/stringtemplate/language/ASTExpr;->getMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 511
    :cond_b
    const-string v5, " instance"

    const-string v6, " using method get/is"

    if-eqz v4, :cond_c

    .line 515
    :try_start_0
    invoke-virtual {p0, v4, p2, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->invokeMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 518
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "Can\'t get property "

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string p3, " from "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 525
    :cond_c
    :try_start_1
    invoke-virtual {v1, p3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_2

    .line 528
    :try_start_2
    invoke-virtual {p0, v4, p2, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->accessField(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_2

    move-object v3, p0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 531
    :try_start_3
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v0, " or direct field access from "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 536
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "Class "

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v0, " has no such attribute: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string p3, " in template context "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-object v3
.end method

.method public rest(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 1012
    :cond_0
    invoke-static {p1}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1013
    instance-of v0, p1, Ljava/util/Iterator;

    if-eqz v0, :cond_4

    .line 1014
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1015
    check-cast p1, Ljava/util/Iterator;

    .line 1016
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    return-object p0

    .line 1019
    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1020
    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 1021
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 1022
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    return-object p0
.end method

.method protected setSoleFormalArgumentToIthValue(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;Ljava/lang/Object;)V
    .locals 4

    .line 371
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 374
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "anonymous"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    .line 376
    :goto_0
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    if-eq v1, v3, :cond_1

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_3

    :cond_1
    if-eqz v0, :cond_2

    .line 377
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v0

    if-le v0, v3, :cond_2

    .line 378
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "too many arguments on {...} template: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    .line 383
    :cond_2
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    .line 384
    invoke-interface {p0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object p0

    aget-object p0, p0, v2

    check-cast p0, Ljava/lang/String;

    .line 385
    invoke-interface {p2, p0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method

.method public strip(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1059
    :cond_0
    invoke-static {p1}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1060
    instance-of p1, p0, Ljava/util/Iterator;

    if-eqz p1, :cond_3

    .line 1061
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1062
    check-cast p0, Ljava/util/Iterator;

    .line 1063
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1064
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1065
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object p1

    :cond_3
    return-object p0
.end method

.method public testAttributeTrue(Ljava/lang/Object;)Z
    .locals 2

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 600
    :cond_0
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    .line 601
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 603
    :cond_1
    instance-of v0, p1, Ljava/util/Collection;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 604
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-lez p1, :cond_2

    return v1

    :cond_2
    return p0

    .line 606
    :cond_3
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_5

    .line 607
    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-lez p1, :cond_4

    return v1

    :cond_4
    return p0

    .line 609
    :cond_5
    instance-of p0, p1, Ljava/util/Iterator;

    if-eqz p0, :cond_6

    .line 610
    check-cast p1, Ljava/util/Iterator;

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0

    :cond_6
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 1149
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    invoke-interface {p0}, Lantlr/collections/AST;->toStringList()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public trunc(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 1077
    :cond_0
    invoke-static {p1}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1078
    instance-of v0, p1, Ljava/util/Iterator;

    if-eqz v0, :cond_2

    .line 1079
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1080
    check-cast p1, Ljava/util/Iterator;

    .line 1081
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1082
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1083
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method protected write(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 1

    if-nez p2, :cond_0

    .line 673
    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->nullValue:Ljava/lang/String;

    if-nez p2, :cond_0

    const/4 p0, -0x1

    return p0

    .line 680
    :cond_0
    :try_start_0
    instance-of v0, p2, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->writeTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result p0

    return p0

    .line 681
    :cond_1
    invoke-static {p2}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertAnythingIteratableToIterator(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 682
    instance-of v0, p2, Ljava/util/Iterator;

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->writeIterableValue(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result p0

    return p0

    .line 683
    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->writePOJO(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 686
    new-instance p3, Ljava/lang/StringBuffer;

    const-string v0, "problem writing object: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public write(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 138
    const-string v0, "anchor"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getOption(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_0

    .line 140
    invoke-interface {p2}, Lorg/antlr/stringtemplate/StringTemplateWriter;->pushAnchorPoint()V

    .line 142
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getIndentation()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Lorg/antlr/stringtemplate/StringTemplateWriter;->pushIndentation(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ASTExpr;->handleExprOptions(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 145
    new-instance v2, Lorg/antlr/stringtemplate/language/ActionEvaluator;

    invoke-direct {v2, p1, p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplateWriter;)V

    .line 149
    :try_start_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->action(Lantlr/collections/AST;)I

    move-result v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 152
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, "can\'t evaluate tree: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    invoke-interface {p0}, Lantlr/collections/AST;->toStringList()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0, v2}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 154
    :goto_0
    invoke-interface {p2}, Lorg/antlr/stringtemplate/StringTemplateWriter;->popIndentation()Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 156
    invoke-interface {p2}, Lorg/antlr/stringtemplate/StringTemplateWriter;->popAnchorPoint()V

    :cond_1
    return v1
.end method

.method public writeAttribute(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 0

    .line 660
    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->write(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result p0

    return p0
.end method

.method protected writeIterableValue(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 761
    check-cast p2, Ljava/util/Iterator;

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 763
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 764
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 765
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->nullValue:Ljava/lang/String;

    :cond_1
    if-eqz v3, :cond_0

    .line 769
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->separatorString:Ljava/lang/String;

    const/4 v5, -0x1

    if-nez v4, :cond_2

    .line 772
    invoke-virtual {p0, p1, v3, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->write(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v3

    if-eq v3, v5, :cond_0

    add-int/2addr v1, v3

    goto :goto_0

    .line 779
    :cond_2
    instance-of v4, v3, Lorg/antlr/stringtemplate/StringTemplate;

    const/4 v6, 0x1

    if-eqz v4, :cond_7

    .line 780
    move-object v7, v3

    check-cast v7, Lorg/antlr/stringtemplate/StringTemplate;

    .line 781
    invoke-virtual {v7}, Lorg/antlr/stringtemplate/StringTemplate;->getChunks()Ljava/util/List;

    move-result-object v8

    if-eqz v8, :cond_3

    invoke-virtual {v7}, Lorg/antlr/stringtemplate/StringTemplate;->getChunks()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    goto :goto_1

    :cond_3
    move v8, v0

    :goto_1
    move v9, v0

    move v10, v6

    :goto_2
    if-ge v9, v8, :cond_5

    .line 784
    invoke-virtual {v7}, Lorg/antlr/stringtemplate/StringTemplate;->getChunks()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/antlr/stringtemplate/language/Expr;

    .line 785
    instance-of v11, v11, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    if-nez v11, :cond_4

    move v10, v0

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_5
    if-nez v10, :cond_7

    if-eqz v2, :cond_6

    .line 789
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->separatorString:Ljava/lang/String;

    if-eqz v2, :cond_6

    .line 790
    invoke-interface {p3, v2}, Lorg/antlr/stringtemplate/StringTemplateWriter;->writeSeparator(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v1, v2

    .line 792
    :cond_6
    invoke-virtual {p0, p1, v3, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->write(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v2

    goto :goto_3

    :cond_7
    if-nez v4, :cond_9

    .line 799
    instance-of v4, v3, Ljava/util/Iterator;

    if-nez v4, :cond_9

    if-eqz v2, :cond_8

    .line 804
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->separatorString:Ljava/lang/String;

    if-eqz v2, :cond_8

    .line 805
    invoke-interface {p3, v2}, Lorg/antlr/stringtemplate/StringTemplateWriter;->writeSeparator(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v1, v2

    .line 807
    :cond_8
    invoke-virtual {p0, p1, v3, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->write(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v2

    :goto_3
    add-int/2addr v1, v2

    move v2, v6

    goto :goto_0

    .line 823
    :cond_9
    new-instance v4, Ljava/io/StringWriter;

    invoke-direct {v4}, Ljava/io/StringWriter;-><init>()V

    .line 824
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v7

    invoke-virtual {v7, v4}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;

    move-result-object v4

    .line 826
    invoke-virtual {p0, p1, v3, v4}, Lorg/antlr/stringtemplate/language/ASTExpr;->write(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v4

    if-eq v4, v5, :cond_0

    if-eqz v2, :cond_a

    .line 829
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->separatorString:Ljava/lang/String;

    if-eqz v2, :cond_a

    .line 830
    invoke-interface {p3, v2}, Lorg/antlr/stringtemplate/StringTemplateWriter;->writeSeparator(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v1, v2

    .line 833
    :cond_a
    invoke-virtual {p0, p1, v3, p3}, Lorg/antlr/stringtemplate/language/ASTExpr;->write(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v2

    goto :goto_3

    :cond_b
    return v1
.end method

.method protected writePOJO(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 693
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 697
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->formatString:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-interface {p1, p2, v0}, Lorg/antlr/stringtemplate/AttributeRenderer;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 698
    :cond_0
    invoke-interface {p1, p2}, Lorg/antlr/stringtemplate/AttributeRenderer;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 700
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 701
    :goto_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->wrapString:Ljava/lang/String;

    if-eqz p0, :cond_2

    invoke-interface {p3, p1, p0}, Lorg/antlr/stringtemplate/StringTemplateWriter;->write(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 702
    :cond_2
    invoke-interface {p3, p1}, Lorg/antlr/stringtemplate/StringTemplateWriter;->write(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method protected writeTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 708
    check-cast p2, Lorg/antlr/stringtemplate/StringTemplate;

    .line 715
    invoke-virtual {p2, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 718
    invoke-static {}, Lorg/antlr/stringtemplate/StringTemplate;->inLintMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lorg/antlr/stringtemplate/StringTemplate;->isRecursiveEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 723
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuffer;

    const-string p3, "infinite recursion to "

    invoke-direct {p1, p3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateDeclaratorString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p3, " referenced in "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p2}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstance()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p3

    invoke-virtual {p3}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateDeclaratorString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p3, "; stack trace:\n"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p2}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackTrace()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 731
    :cond_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->wrapString:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 732
    invoke-interface {p3, v0}, Lorg/antlr/stringtemplate/StringTemplateWriter;->writeWrapSeparator(Ljava/lang/String;)I

    .line 735
    :cond_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->formatString:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 736
    sget-object v0, Lorg/antlr/stringtemplate/language/ASTExpr;->class$java$lang$String:Ljava/lang/Class;

    if-nez v0, :cond_2

    const-string v0, "java.lang.String"

    invoke-static {v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/language/ASTExpr;->class$java$lang$String:Ljava/lang/Class;

    :cond_2
    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 742
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 743
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;

    move-result-object p1

    .line 745
    invoke-virtual {p2, p1}, Lorg/antlr/stringtemplate/StringTemplate;->write(Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    .line 746
    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ASTExpr;->formatString:Ljava/lang/String;

    invoke-interface {v0, p1, p0}, Lorg/antlr/stringtemplate/AttributeRenderer;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Lorg/antlr/stringtemplate/StringTemplateWriter;->write(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 750
    :cond_3
    invoke-virtual {p2, p3}, Lorg/antlr/stringtemplate/StringTemplate;->write(Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result p0

    return p0
.end method
