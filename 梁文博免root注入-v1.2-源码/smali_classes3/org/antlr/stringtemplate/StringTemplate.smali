.class public Lorg/antlr/stringtemplate/StringTemplate;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;,
        Lorg/antlr/stringtemplate/StringTemplate$Aggregate;
    }
.end annotation


# static fields
.field public static final ANONYMOUS_ST_NAME:Ljava/lang/String; = "anonymous"

.field public static final REGION_EMBEDDED:I = 0x2

.field public static final REGION_EXPLICIT:I = 0x3

.field public static final REGION_IMPLICIT:I = 0x1

.field public static final VERSION:Ljava/lang/String; = "3.2.1"

.field static synthetic class$java$io$Reader:Ljava/lang/Class; = null

.field static synthetic class$org$antlr$stringtemplate$StringTemplate:Ljava/lang/Class; = null

.field static synthetic class$org$antlr$stringtemplate$StringTemplate$STAttributeList:Ljava/lang/Class; = null

.field public static defaultGroup:Lorg/antlr/stringtemplate/StringTemplateGroup; = null

.field static lintMode:Z = false

.field private static templateCounter:I


# instance fields
.field protected argumentContext:Ljava/util/Map;

.field protected argumentsAST:Lorg/antlr/stringtemplate/language/StringTemplateAST;

.field protected attributeRenderers:Ljava/util/Map;

.field protected attributes:Ljava/util/Map;

.field protected chunks:Ljava/util/List;

.field protected enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

.field protected formalArguments:Ljava/util/LinkedHashMap;

.field protected group:Lorg/antlr/stringtemplate/StringTemplateGroup;

.field protected groupFileLine:I

.field protected isRegion:Z

.field listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

.field protected name:Ljava/lang/String;

.field protected nativeGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

.field protected numberOfDefaultArgumentValues:I

.field protected passThroughAttributes:Z

.field protected pattern:Ljava/lang/String;

.field protected referencedAttributes:Ljava/util/List;

.field protected regionDefType:I

.field protected regions:Ljava/util/Set;

.field protected templateID:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lorg/antlr/stringtemplate/StringTemplateGroup;

    const-string v1, "defaultGroup"

    const-string v2, "."

    invoke-direct {v0, v1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplate;->defaultGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->referencedAttributes:Ljava/util/List;

    const-string v1, "anonymous"

    iput-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->name:Ljava/lang/String;

    invoke-static {}, Lorg/antlr/stringtemplate/StringTemplate;->getNextTemplateCounter()I

    move-result v1

    iput v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->templateID:I

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentContext:Ljava/util/Map;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentsAST:Lorg/antlr/stringtemplate/language/StringTemplateAST;

    sget-object v1, Lorg/antlr/stringtemplate/language/FormalArgument;->UNKNOWN:Ljava/util/LinkedHashMap;

    iput-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    const/4 v1, 0x0

    iput v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->numberOfDefaultArgumentValues:I

    iput-boolean v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->passThroughAttributes:Z

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplate;->defaultGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 2

    invoke-direct {p0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    new-instance v0, Lorg/antlr/stringtemplate/StringTemplateGroup;

    const-string v1, "defaultGroup"

    invoke-direct {v0, v1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    :cond_0
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    iput-object p3, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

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

.method private static declared-synchronized getNextTemplateCounter()I
    .locals 2

    const-class v0, Lorg/antlr/stringtemplate/StringTemplate;

    monitor-enter v0

    :try_start_0
    sget v1, Lorg/antlr/stringtemplate/StringTemplate;->templateCounter:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lorg/antlr/stringtemplate/StringTemplate;->templateCounter:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_0
.end method

.method public static inLintMode()Z
    .locals 1

    sget-boolean v0, Lorg/antlr/stringtemplate/StringTemplate;->lintMode:Z

    return v0
.end method

.method public static isRecursiveEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    const/4 v2, 0x1

    if-ne v1, p0, :cond_1

    return v2

    :cond_1
    :goto_0
    if-eqz v1, :cond_3

    if-ne v1, p0, :cond_2

    return v2

    :cond_2
    iget-object v1, v1, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    goto :goto_0

    :cond_3
    return v0
.end method

.method public static resetTemplateCounter()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lorg/antlr/stringtemplate/StringTemplate;->templateCounter:I

    return-void
.end method

.method public static setLintMode(Z)V
    .locals 0

    sput-boolean p0, Lorg/antlr/stringtemplate/StringTemplate;->lintMode:Z

    return-void
.end method


# virtual methods
.method public addChunk(Lorg/antlr/stringtemplate/language/Expr;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addRegionName(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->regions:Ljava/util/Set;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->regions:Ljava/util/Set;

    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->regions:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected breakTemplateIntoChunks()V
    .locals 4

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->pattern:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getTemplateLexerClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Lorg/antlr/stringtemplate/StringTemplate;->class$org$antlr$stringtemplate$StringTemplate:Ljava/lang/Class;

    if-nez v2, :cond_1

    const-string v2, "org.antlr.stringtemplate.StringTemplate"

    invoke-static {v2}, Lorg/antlr/stringtemplate/StringTemplate;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/antlr/stringtemplate/StringTemplate;->class$org$antlr$stringtemplate$StringTemplate:Ljava/lang/Class;

    :cond_1
    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lorg/antlr/stringtemplate/StringTemplate;->class$java$io$Reader:Ljava/lang/Class;

    if-nez v2, :cond_2

    const-string v2, "java.io.Reader"

    invoke-static {v2}, Lorg/antlr/stringtemplate/StringTemplate;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/antlr/stringtemplate/StringTemplate;->class$java$io$Reader:Ljava/lang/Class;

    :cond_2
    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-instance v1, Ljava/io/StringReader;

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->pattern:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lantlr/CharScanner;

    const-string v1, "org.antlr.stringtemplate.language.ChunkToken"

    invoke-virtual {v0, v1}, Lantlr/CharScanner;->setTokenObjectClass(Ljava/lang/String;)V

    new-instance v1, Lorg/antlr/stringtemplate/language/TemplateParser;

    invoke-direct {v1, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;-><init>(Lantlr/TokenStream;)V

    invoke-virtual {v1, p0}, Lorg/antlr/stringtemplate/language/TemplateParser;->template(Lorg/antlr/stringtemplate/StringTemplate;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getOutermostName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    const-string v2, "<unknown>"

    :goto_0
    if-eqz v1, :cond_4

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, " nested in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, "problem parsing template \'"

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected checkForTrouble()V
    .locals 4

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->referencedAttributes:Ljava/util/List;

    if-eqz v2, :cond_0

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ": set but not used: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/StringTemplate;->warning(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected checkNullAttributeAgainstFormalArguments(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v0

    sget-object v1, Lorg/antlr/stringtemplate/language/FormalArgument;->UNKNOWN:Ljava/util/LinkedHashMap;

    if-ne v0, v1, :cond_0

    iget-object p1, p1, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->checkNullAttributeAgainstFormalArguments(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->lookupFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;

    move-result-object p1

    if-eqz p1, :cond_2

    :cond_1
    return-void

    :cond_2
    new-instance p1, Ljava/util/NoSuchElementException;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "no such attribute: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v0, " in template context "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public containsRegionName(Ljava/lang/String;)Z
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->regions:Ljava/util/Set;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public defineEmptyFormalArgumentList()V
    .locals 1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setFormalArguments(Ljava/util/LinkedHashMap;)V

    return-void
.end method

.method public defineFormalArgument(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->defineFormalArgument(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V

    return-void
.end method

.method public defineFormalArgument(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 2

    if-eqz p2, :cond_0

    iget v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->numberOfDefaultArgumentValues:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->numberOfDefaultArgumentValues:I

    :cond_0
    new-instance v0, Lorg/antlr/stringtemplate/language/FormalArgument;

    invoke-direct {v0, p1, p2}, Lorg/antlr/stringtemplate/language/FormalArgument;-><init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    sget-object v1, Lorg/antlr/stringtemplate/language/FormalArgument;->UNKNOWN:Ljava/util/LinkedHashMap;

    if-ne p2, v1, :cond_1

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    :cond_1
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public defineFormalArguments(Ljava/util/List;)V
    .locals 2

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/StringTemplate;->defineFormalArgument(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected dup(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 0

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->attributeRenderers:Ljava/util/Map;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->attributeRenderers:Ljava/util/Map;

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->pattern:Ljava/lang/String;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->pattern:Ljava/lang/String;

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    iget p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->numberOfDefaultArgumentValues:I

    iput p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->numberOfDefaultArgumentValues:I

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->name:Ljava/lang/String;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->name:Ljava/lang/String;

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->nativeGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->nativeGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->regions:Ljava/util/Set;

    iput-object p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->regions:Ljava/util/Set;

    iget-boolean p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->isRegion:Z

    iput-boolean p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->isRegion:Z

    iget p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->regionDefType:I

    iput p0, p2, Lorg/antlr/stringtemplate/StringTemplate;->regionDefType:I

    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_0
    const-string p0, "StringTemplate: error: "

    if-eqz p2, :cond_2

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, p0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ": "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    instance-of p0, p2, Ljava/lang/reflect/InvocationTargetException;

    if-eqz p0, :cond_1

    check-cast p2, Ljava/lang/reflect/InvocationTargetException;

    invoke-virtual {p2}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p2

    :cond_1
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p2, p0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    return-void

    :cond_2
    sget-object p2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public get(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    sget-boolean v1, Lorg/antlr/stringtemplate/StringTemplate;->lintMode:Z

    if-eqz v1, :cond_1

    invoke-virtual {p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->trackAttributeReference(Ljava/lang/String;)V

    :cond_1
    iget-object v1, p1, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-eqz v1, :cond_2

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_3

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getArgumentContext()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :cond_3
    if-nez v1, :cond_4

    iget-boolean v2, p1, Lorg/antlr/stringtemplate/StringTemplate;->passThroughAttributes:Z

    if-nez v2, :cond_4

    invoke-virtual {p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;

    move-result-object v2

    if-eqz v2, :cond_4

    return-object v0

    :cond_4
    if-nez v1, :cond_6

    iget-object v0, p1, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v0, :cond_5

    invoke-virtual {p0, v0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->get(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_5
    if-nez v0, :cond_6

    iget-object p0, p1, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_6
    return-object v1
.end method

.method public getArgumentContext()Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentContext:Ljava/util/Map;

    return-object p0
.end method

.method public getArgumentsAST()Lorg/antlr/stringtemplate/language/StringTemplateAST;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentsAST:Lorg/antlr/stringtemplate/language/StringTemplateAST;

    return-object p0
.end method

.method public getAttribute(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->get(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->checkNullAttributeAgainstFormalArguments(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributeRenderers:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/AttributeRenderer;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;

    move-result-object p0

    return-object p0
.end method

.method public getAttributes()Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    return-object p0
.end method

.method public getChunks()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    return-object p0
.end method

.method public getDOTForDependencyGraph(Z)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 5

    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v1, "digraph StringTemplateDependencyGraph {\nnode [shape=$shape$, $if(width)$width=$width$,$endif$      $if(height)$height=$height$,$endif$ fontsize=$fontsize$];\n$edges:{e|\"$e.src$\" -> \"$e.trg$\"\n}$}\n"

    invoke-direct {v0, v1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0, v1, p1}, Lorg/antlr/stringtemplate/StringTemplate;->getDependencyGraph(Ljava/util/Map;Z)V

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "edges.{src,trg}"

    invoke-virtual {v0, v4, p1, v3}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string p0, "shape"

    const-string p1, "none"

    invoke-virtual {v0, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "fontsize"

    const-string p1, "11"

    invoke-virtual {v0, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "height"

    const-string p1, "0"

    invoke-virtual {v0, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public getDependencyGraph(Ljava/util/Map;Z)V
    .locals 7

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateHeaderString(Z)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v4, :cond_1

    check-cast v3, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateHeaderString(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, p1, v0, v4}, Lorg/antlr/stringtemplate/StringTemplate;->putToMultiValuedMap(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getDependencyGraph(Ljava/util/Map;Z)V

    goto :goto_0

    :cond_1
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_3

    check-cast v3, Ljava/util/List;

    move v4, v2

    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v6, :cond_2

    check-cast v5, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v5, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateHeaderString(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, p1, v0, v6}, Lorg/antlr/stringtemplate/StringTemplate;->putToMultiValuedMap(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getDependencyGraph(Ljava/util/Map;Z)V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    instance-of v4, v3, Ljava/util/Map;

    if-eqz v4, :cond_0

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v5, :cond_4

    check-cast v4, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateHeaderString(Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, p1, v0, v5}, Lorg/antlr/stringtemplate/StringTemplate;->putToMultiValuedMap(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getDependencyGraph(Ljava/util/Map;Z)V

    goto :goto_2

    :cond_5
    :goto_3
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    if-eqz v1, :cond_8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_8

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/stringtemplate/language/Expr;

    instance-of v3, v1, Lorg/antlr/stringtemplate/language/ASTExpr;

    if-eqz v3, :cond_7

    check-cast v1, Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object v1

    new-instance v3, Lantlr/CommonAST;

    new-instance v4, Lantlr/CommonToken;

    const/4 v5, 0x7

    const-string v6, "include"

    invoke-direct {v4, v5, v6}, Lantlr/CommonToken;-><init>(ILjava/lang/String;)V

    invoke-direct {v3, v4}, Lantlr/CommonAST;-><init>(Lantlr/Token;)V

    invoke-interface {v1, v3}, Lantlr/collections/AST;->findAllPartial(Lantlr/collections/AST;)Lantlr/collections/ASTEnumeration;

    move-result-object v1

    :cond_6
    :goto_4
    invoke-interface {v1}, Lantlr/collections/ASTEnumeration;->hasMoreNodes()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v1}, Lantlr/collections/ASTEnumeration;->nextNode()Lantlr/collections/AST;

    move-result-object v3

    invoke-interface {v3}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v3

    invoke-interface {v3}, Lantlr/collections/AST;->getText()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuffer;

    const-string v6, "found include "

    invoke-direct {v5, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0, v3}, Lorg/antlr/stringtemplate/StringTemplate;->putToMultiValuedMap(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getDependencyGraph(Ljava/util/Map;Z)V

    goto :goto_4

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_8
    return-void
.end method

.method public getEnclosingInstance()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    return-object p0
.end method

.method public getEnclosingInstanceStackString()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    :goto_0
    const-string v1, ""

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-boolean v3, p0, Lorg/antlr/stringtemplate/StringTemplate;->passThroughAttributes:Z

    if-eqz v3, :cond_0

    const-string v1, "(...)"

    :cond_0
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getEnclosingInstanceStackTrace()Ljava/lang/String;
    .locals 13

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    :goto_0
    if-eqz p0, :cond_a

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateDeclaratorString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, " (start of recursive cycle)\n..."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_3

    :cond_0
    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateDeclaratorString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-eqz v2, :cond_8

    const-string v2, ", attributes=["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, ", "

    if-lez v4, :cond_2

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v7, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    instance-of v7, v5, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v8, ">"

    const-string v9, "()@"

    if-eqz v7, :cond_3

    check-cast v5, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v6, "=<"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateID()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_3
    instance-of v7, v5, Ljava/util/List;

    if-eqz v7, :cond_1

    const-string v7, "=List[.."

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    check-cast v5, Ljava/util/List;

    move v7, v3

    move v10, v7

    :goto_2
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_6

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v12, v11, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v12, :cond_5

    if-lez v10, :cond_4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_4
    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v12, "<"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v11}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v11}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateID()I

    move-result v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_6
    const-string v5, "..]"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_1

    :cond_7
    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_8
    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->referencedAttributes:Ljava/util/List;

    if-eqz v2, :cond_9

    const-string v2, ", references="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->referencedAttributes:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    :cond_9
    const-string v2, ">\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    goto/16 :goto_0

    :cond_a
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    if-nez v0, :cond_0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/antlr/stringtemplate/language/FormalArgument;

    return-object p0
.end method

.method public getFormalArguments()Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method public getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-object p0
.end method

.method public getGroupFileLine()I
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplate;->getGroupFileLine()I

    move-result p0

    return p0

    :cond_0
    iget p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->groupFileLine:I

    return p0
.end method

.method public getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->nativeGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->createStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->createStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    :goto_0
    invoke-virtual {p0, p0, v0}, Lorg/antlr/stringtemplate/StringTemplate;->dup(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplate;)V

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->nativeGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-object p0
.end method

.method public getOutermostEnclosingInstance()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplate;->getOutermostEnclosingInstance()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getOutermostName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplate;->getOutermostName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getRegionDefType()I
    .locals 0

    iget p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->regionDefType:I

    return p0
.end method

.method public getTemplate()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->pattern:Ljava/lang/String;

    return-object p0
.end method

.method public getTemplateDeclaratorString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, ")@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateID()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, ">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getTemplateHeaderString(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTemplateID()I
    .locals 0

    iget p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->templateID:I

    return p0
.end method

.method public isRegion()Z
    .locals 0

    iget-boolean p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->isRegion:Z

    return p0
.end method

.method public lookupFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;
    .locals 1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->lookupFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public parseAction(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/ASTExpr;
    .locals 5

    const-string v0, "Can\'t parse chunk: "

    new-instance v1, Lorg/antlr/stringtemplate/language/ActionLexer;

    new-instance v2, Ljava/io/StringReader;

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;-><init>(Ljava/io/Reader;)V

    new-instance v2, Lorg/antlr/stringtemplate/language/ActionParser;

    invoke-direct {v2, v1, p0}, Lorg/antlr/stringtemplate/language/ActionParser;-><init>(Lantlr/TokenStream;Lorg/antlr/stringtemplate/StringTemplate;)V

    const-string v3, "org.antlr.stringtemplate.language.StringTemplateAST"

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->setASTNodeClass(Ljava/lang/String;)V

    const-string v3, "org.antlr.stringtemplate.language.StringTemplateToken"

    invoke-virtual {v1, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->setTokenObjectClass(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v2}, Lorg/antlr/stringtemplate/language/ActionParser;->action()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/language/ActionParser;->getAST()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v2}, Lantlr/collections/AST;->getType()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    new-instance v1, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    invoke-direct {v1, p0, v2}, Lorg/antlr/stringtemplate/language/ConditionalExpr;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Lantlr/collections/AST;)V

    return-object v1

    :cond_0
    new-instance v3, Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-direct {v3, p0, v2, v1}, Lorg/antlr/stringtemplate/language/ASTExpr;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Lantlr/collections/AST;Ljava/util/Map;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lantlr/TokenStreamException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected parseAggregateAttributeSpec(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 5

    const/16 p0, 0x2e

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    const-string v0, "invalid aggregate attribute format: "

    if-lez p0, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    add-int/2addr p0, v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, p0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/util/StringTokenizer;

    const-string v4, "{,}"

    invoke-direct {v3, p0, v4, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, "{"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v2, ","

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p2, "}"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public printDebugString()V
    .locals 11

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "template-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "chunks="

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "attributes=["

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    if-lez v2, :cond_1

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->print(C)V

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v6, "="

    if-eqz v5, :cond_2

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    check-cast v4, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/StringTemplate;->printDebugString()V

    goto :goto_3

    :cond_2
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_4

    check-cast v4, Ljava/util/ArrayList;

    move v5, v1

    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, "["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, "] is "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    instance-of v8, v7, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v8, :cond_3

    check-cast v7, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v7}, Lorg/antlr/stringtemplate/StringTemplate;->printDebugString()V

    goto :goto_2

    :cond_3
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v8, v7}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_5
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_6
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "]\n"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method protected putToMultiValuedMap(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    if-nez p0, :cond_0

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0, p3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public rawSetArgumentAttribute(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p1, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    sget-object v1, Lorg/antlr/stringtemplate/language/FormalArgument;->UNKNOWN:Ljava/util/LinkedHashMap;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1, p3}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance p2, Ljava/util/NoSuchElementException;

    new-instance p4, Ljava/lang/StringBuffer;

    const-string v0, "template "

    invoke-direct {p4, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p4, " has no such attribute: "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p3, " in template context "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_0
    if-nez p4, :cond_1

    return-void

    :cond_1
    invoke-interface {p2, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected rawSetAttribute(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    sget-object v1, Lorg/antlr/stringtemplate/language/FormalArgument;->UNKNOWN:Ljava/util/LinkedHashMap;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArgument(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/FormalArgument;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance p1, Ljava/util/NoSuchElementException;

    new-instance p3, Ljava/lang/StringBuffer;

    const-string v0, "no such attribute: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string p3, " in template context "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    if-nez p3, :cond_1

    return-void

    :cond_1
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public registerRenderer(Ljava/lang/Class;Lorg/antlr/stringtemplate/AttributeRenderer;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributeRenderers:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributeRenderers:Ljava/util/Map;

    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributeRenderers:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeAttribute(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    return-void
.end method

.method public setArgumentContext(Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentContext:Ljava/util/Map;

    return-void
.end method

.method public setArgumentsAST(Lorg/antlr/stringtemplate/language/StringTemplateAST;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentsAST:Lorg/antlr/stringtemplate/language/StringTemplateAST;

    return-void
.end method

.method public setAttribute(Ljava/lang/String;I)V
    .locals 1

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3

    if-eqz p2, :cond_8

    if-eqz p1, :cond_8

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_7

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    :cond_0
    instance-of v0, p2, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v0, :cond_1

    move-object v0, p2

    check-cast v0, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v0, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    goto :goto_0

    :cond_1
    invoke-static {p2}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertArrayToList(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->rawSetAttribute(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Lorg/antlr/stringtemplate/StringTemplate;->class$org$antlr$stringtemplate$StringTemplate$STAttributeList:Ljava/lang/Class;

    if-nez v2, :cond_3

    const-string v2, "org.antlr.stringtemplate.StringTemplate$STAttributeList"

    invoke-static {v2}, Lorg/antlr/stringtemplate/StringTemplate;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/antlr/stringtemplate/StringTemplate;->class$org$antlr$stringtemplate$StringTemplate$STAttributeList:Ljava/lang/Class;

    :cond_3
    if-ne v1, v2, :cond_4

    check-cast v0, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;

    goto :goto_2

    :cond_4
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_5

    check-cast v0, Ljava/util/List;

    new-instance v1, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;-><init>(I)V

    invoke-virtual {v1, v0}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-virtual {p0, v0, p1, v1}, Lorg/antlr/stringtemplate/StringTemplate;->rawSetAttribute(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    new-instance v1, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;

    invoke-direct {v1}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;-><init>()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-virtual {p0, v2, p1, v1}, Lorg/antlr/stringtemplate/StringTemplate;->rawSetAttribute(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;->add(Ljava/lang/Object;)Z

    :goto_1
    move-object v0, v1

    :goto_2
    instance-of p0, p2, Ljava/util/List;

    if-eqz p0, :cond_6

    if-eq v0, p2, :cond_8

    check-cast p2, Ljava/util/List;

    invoke-virtual {v0, p2}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_6
    invoke-virtual {v0, p2}, Lorg/antlr/stringtemplate/StringTemplate$STAttributeList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "cannot have \'.\' in attribute names"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    return-void
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    filled-new-array {p2, p3, p4, p5}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    filled-new-array {p2, p3, p4, p5, p6}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method protected setAttribute(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->parseAggregateAttributeSpec(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_3

    array-length v2, p2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ne v2, v3, :cond_2

    new-instance p1, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;

    invoke-direct {p1}, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;-><init>()V

    const/4 v2, 0x0

    :goto_0
    array-length v3, p2

    if-ge v2, v3, :cond_1

    aget-object v3, p2, v2

    instance-of v4, v3, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    goto :goto_1

    :cond_0
    invoke-static {v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->convertArrayToList(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_1
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4, v3}, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;->put(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v1, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "number of properties in \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "\' != number of values"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "missing properties or values for \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setAttributeRenderers(Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributeRenderers:Ljava/util/Map;

    return-void
.end method

.method public setAttributes(Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    return-void
.end method

.method public setDefaultArgumentValues()V
    .locals 6

    iget v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->numberOfDefaultArgumentValues:I

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentContext:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentContext:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    sget-object v1, Lorg/antlr/stringtemplate/language/FormalArgument;->UNKNOWN:Ljava/util/LinkedHashMap;

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/FormalArgument;

    iget-object v3, v2, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/StringTemplate;->getAttribute(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    iget-object v3, v2, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v4, v2, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v4, v4, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2

    iget-object v2, v2, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v2, v2, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    const/4 v4, 0x0

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lorg/antlr/stringtemplate/language/ASTExpr;

    if-eqz v4, :cond_2

    check-cast v2, Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object v4

    invoke-interface {v4}, Lantlr/collections/AST;->getType()I

    move-result v4

    const/16 v5, 0x9

    if-ne v4, v5, :cond_2

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->evaluateExpression(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :cond_2
    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplate;->argumentContext:Ljava/util/Map;

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    return-void
.end method

.method public setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 2

    if-eq p0, p1, :cond_0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->enclosingInstance:Lorg/antlr/stringtemplate/StringTemplate;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "cannot embed template "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, " in itself"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setErrorListener(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    return-void
.end method

.method public setFormalArguments(Ljava/util/LinkedHashMap;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->formalArguments:Ljava/util/LinkedHashMap;

    return-void
.end method

.method public setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-void
.end method

.method public setGroupFileLine(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->groupFileLine:I

    return-void
.end method

.method public setIsRegion(Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->isRegion:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->name:Ljava/lang/String;

    return-void
.end method

.method public setNativeGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->nativeGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-void
.end method

.method public setPassThroughAttributes(Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->passThroughAttributes:Z

    return-void
.end method

.method public setPredefinedAttributes()V
    .locals 0

    invoke-static {}, Lorg/antlr/stringtemplate/StringTemplate;->inLintMode()Z

    return-void
.end method

.method public setRegionDefType(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->regionDefType:I

    return-void
.end method

.method public setTemplate(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplate;->pattern:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->breakTemplateIntoChunks()V

    return-void
.end method

.method public toDebugString()Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "template-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplateDeclaratorString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "chunks="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    const-string v1, "attributes=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    if-lez v2, :cond_1

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v4, :cond_2

    check-cast v3, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->toDebugString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplate;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(I)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;

    move-result-object v1

    invoke-interface {v1, p1}, Lorg/antlr/stringtemplate/StringTemplateWriter;->setLineWidth(I)V

    :try_start_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/StringTemplate;->write(Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v2, "Got IOException writing to writer "

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    :goto_0
    const/4 p0, -0x1

    invoke-interface {v1, p0}, Lorg/antlr/stringtemplate/StringTemplateWriter;->setLineWidth(I)V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toStructureString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplate;->toStructureString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toStructureString(I)Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x1

    :goto_0
    if-gt v1, p1, :cond_0

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, ":\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    if-eqz v1, :cond_6

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v3, :cond_2

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplate;

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;->toStructureString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    instance-of v3, v2, Ljava/util/List;

    if-eqz v3, :cond_4

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x0

    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v5, :cond_3

    check-cast v4, Lorg/antlr/stringtemplate/StringTemplate;

    add-int/lit8 v5, p1, 0x1

    invoke-virtual {v4, v5}, Lorg/antlr/stringtemplate/StringTemplate;->toStructureString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    instance-of v3, v2, Ljava/util/Map;

    if-eqz v3, :cond_1

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v4, :cond_5

    check-cast v3, Lorg/antlr/stringtemplate/StringTemplate;

    add-int/lit8 v4, p1, 0x1

    invoke-virtual {v3, v4}, Lorg/antlr/stringtemplate/StringTemplate;->toStructureString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected trackAttributeReference(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->referencedAttributes:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->referencedAttributes:Ljava/util/List;

    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->referencedAttributes:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public warning(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->warning(Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "StringTemplate: warning: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public write(Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iget-boolean v0, v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->debugTemplateOutput:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0, p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->emitTemplateStartDebugString(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)V

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->setPredefinedAttributes()V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->setDefaultArgumentValues()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    move v2, v0

    move v4, v2

    move v3, v1

    :goto_0
    iget-object v5, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    const/4 v6, -0x1

    if-eqz v5, :cond_5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_5

    iget-object v5, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/antlr/stringtemplate/language/Expr;

    invoke-virtual {v5, p0, p1}, Lorg/antlr/stringtemplate/language/Expr;->write(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v5

    if-gtz v5, :cond_1

    if-nez v2, :cond_1

    add-int/lit8 v7, v2, 0x1

    iget-object v8, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_1

    iget-object v8, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    instance-of v8, v8, Lorg/antlr/stringtemplate/language/NewlineRef;

    if-nez v8, :cond_4

    :cond_1
    if-gtz v5, :cond_2

    add-int/lit8 v7, v2, -0x1

    if-ltz v7, :cond_2

    iget-object v8, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Lorg/antlr/stringtemplate/language/NewlineRef;

    if-eqz v7, :cond_2

    add-int/lit8 v7, v2, 0x1

    iget-object v8, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_2

    iget-object v8, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    instance-of v8, v8, Lorg/antlr/stringtemplate/language/NewlineRef;

    if-eqz v8, :cond_2

    move v2, v7

    :cond_2
    if-eq v5, v6, :cond_3

    add-int/2addr v4, v5

    move v3, v0

    :cond_3
    move v7, v2

    :cond_4
    add-int/lit8 v2, v7, 0x1

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iget-boolean v0, v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->debugTemplateOutput:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0, p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->emitTemplateStopDebugString(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)V

    :cond_6
    sget-boolean p1, Lorg/antlr/stringtemplate/StringTemplate;->lintMode:Z

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->checkForTrouble()V

    :cond_7
    if-eqz v3, :cond_8

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate;->chunks:Ljava/util/List;

    if-eqz p0, :cond_8

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_8

    return v6

    :cond_8
    return v4
.end method
