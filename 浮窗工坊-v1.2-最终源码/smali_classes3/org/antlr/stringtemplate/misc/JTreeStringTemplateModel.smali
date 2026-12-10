.class public Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;
.super Ljava/lang/Object;
.source "JTreeStringTemplateModel.java"

# interfaces
.implements Ljavax/swing/tree/TreeModel;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;,
        Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;,
        Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;,
        Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;,
        Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;,
        Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;
    }
.end annotation


# static fields
.field static synthetic class$java$lang$Object:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ExprWrapper:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$HashMapWrapper:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ListWrapper:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$StringTemplateWrapper:Ljava/lang/Class;

.field static classNameToWrapperMap:Ljava/util/Map;


# instance fields
.field root:Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->classNameToWrapperMap:Ljava/util/Map;

    .line 49
    sget-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$StringTemplateWrapper:Ljava/lang/Class;

    if-nez v1, :cond_0

    const-string v1, "org.antlr.stringtemplate.misc.JTreeStringTemplateModel$StringTemplateWrapper"

    invoke-static {v1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$StringTemplateWrapper:Ljava/lang/Class;

    :cond_0
    const-string v2, "org.antlr.stringtemplate.StringTemplate"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->classNameToWrapperMap:Ljava/util/Map;

    sget-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ExprWrapper:Ljava/lang/Class;

    if-nez v1, :cond_1

    const-string v1, "org.antlr.stringtemplate.misc.JTreeStringTemplateModel$ExprWrapper"

    invoke-static {v1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ExprWrapper:Ljava/lang/Class;

    :cond_1
    const-string v2, "org.antlr.stringtemplate.language.ASTExpr"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->classNameToWrapperMap:Ljava/util/Map;

    sget-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$HashMapWrapper:Ljava/lang/Class;

    if-nez v1, :cond_2

    const-string v1, "org.antlr.stringtemplate.misc.JTreeStringTemplateModel$HashMapWrapper"

    invoke-static {v1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$HashMapWrapper:Ljava/lang/Class;

    :cond_2
    const-string v2, "java.util.Hashtable"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->classNameToWrapperMap:Ljava/util/Map;

    sget-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ListWrapper:Ljava/lang/Class;

    const-string v2, "org.antlr.stringtemplate.misc.JTreeStringTemplateModel$ListWrapper"

    if-nez v1, :cond_3

    invoke-static {v2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ListWrapper:Ljava/lang/Class;

    :cond_3
    const-string v3, "java.util.ArrayList"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->classNameToWrapperMap:Ljava/util/Map;

    sget-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ListWrapper:Ljava/lang/Class;

    if-nez v1, :cond_4

    invoke-static {v2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$org$antlr$stringtemplate$misc$JTreeStringTemplateModel$ListWrapper:Ljava/lang/Class;

    :cond_4
    const-string v2, "java.util.Vector"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 1

    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 319
    iput-object v0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->root:Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    if-eqz p1, :cond_0

    .line 343
    new-instance v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;

    invoke-direct {v0, p1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->root:Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    return-void

    .line 341
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "root is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 50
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

.method public static wrap(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 328
    :try_start_0
    sget-object v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->classNameToWrapperMap:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    const/4 v1, 0x1

    .line 329
    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$java$lang$Object:Ljava/lang/Class;

    if-nez v2, :cond_0

    const-string v2, "java.lang.Object"

    invoke-static {v2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->class$java$lang$Object:Ljava/lang/Class;

    :cond_0
    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 330
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method


# virtual methods
.method public addTreeModelListener(Ljavax/swing/event/TreeModelListener;)V
    .locals 0

    return-void
.end method

.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 357
    :cond_0
    move-object p0, p1

    check-cast p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 0

    if-eqz p1, :cond_0

    .line 364
    move-object p0, p1

    check-cast p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getChildCount(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 362
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "root is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 371
    move-object p0, p1

    check-cast p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 369
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "root or child is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getRoot()Ljava/lang/Object;
    .locals 0

    .line 375
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->root:Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    return-object p0
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 0

    if-eqz p1, :cond_1

    .line 382
    instance-of p0, p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    if-eqz p0, :cond_0

    .line 383
    move-object p0, p1

    check-cast p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->isLeaf(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0

    .line 380
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "node is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeTreeModelListener(Ljavax/swing/event/TreeModelListener;)V
    .locals 0

    return-void
.end method

.method public valueForPathChanged(Ljavax/swing/tree/TreePath;Ljava/lang/Object;)V
    .locals 0

    .line 392
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p1, "heh, who is calling this mystery method?"

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
