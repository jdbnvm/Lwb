.class public Lorg/antlr/stringtemplate/StringTemplateGroup;
.super Ljava/lang/Object;


# static fields
.field public static DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

.field protected static final NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;

.field static synthetic class$java$io$Writer:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

.field static synthetic class$org$antlr$stringtemplate$language$DefaultTemplateLexer:Ljava/lang/Class;

.field protected static defaultTemplateLexerClass:Ljava/lang/Class;

.field private static groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

.field protected static nameToGroupMap:Ljava/util/Map;

.field protected static nameToInterfaceMap:Ljava/util/Map;


# instance fields
.field protected attributeRenderers:Ljava/util/Map;

.field protected debugTemplateOutput:Z

.field fileCharEncoding:Ljava/lang/String;

.field protected interfaces:Ljava/util/List;

.field protected lastCheckedDisk:J

.field protected listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

.field protected maps:Ljava/util/Map;

.field protected name:Ljava/lang/String;

.field protected noDebugStartStopStrings:Ljava/util/Set;

.field protected refreshIntervalInSeconds:I

.field protected rootDir:Ljava/lang/String;

.field protected superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

.field protected templateLexerClass:Ljava/lang/Class;

.field protected templates:Ljava/util/Map;

.field protected templatesDefinedInGroupFile:Z

.field protected userSpecifiedWriter:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$DefaultTemplateLexer:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.antlr.stringtemplate.language.DefaultTemplateLexer"

    invoke-static {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$DefaultTemplateLexer:Ljava/lang/Class;

    :cond_0
    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->defaultTemplateLexerClass:Ljava/lang/Class;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToInterfaceMap:Ljava/util/Map;

    const/4 v0, 0x0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    new-instance v0, Lorg/antlr/stringtemplate/StringTemplateGroup$1;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup$1;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 4

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.antlr.stringtemplate.language.AngleBracketTemplateLexer"

    invoke-static {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    :cond_0
    sget-object v1, Lorg/antlr/stringtemplate/StringTemplateGroup;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Ljava/lang/Class;)V
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-direct {p0, p1, p2, v0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->debugTemplateOutput:Z

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const v0, 0x20c49b

    iput v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    const-string v0, "file.encoding"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    if-nez p2, :cond_0

    sget-object p2, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    if-nez p2, :cond_0

    const-string p2, "org.antlr.stringtemplate.language.AngleBracketTemplateLexer"

    invoke-static {p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    sput-object p2, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    :cond_0
    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    if-eqz p3, :cond_1

    iput-object p3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    :cond_1
    invoke-virtual {p0, p4}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->parseGroup(Ljava/io/Reader;)V

    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->verifyInterfaceImplementations()V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 3

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.antlr.stringtemplate.language.AngleBracketTemplateLexer"

    invoke-static {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    :cond_0
    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-direct {p0, p1, v0, p2, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$DefaultTemplateLexer:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.antlr.stringtemplate.language.DefaultTemplateLexer"

    invoke-static {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$DefaultTemplateLexer:Ljava/lang/Class;

    :cond_0
    invoke-direct {p0, p1, p2, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->debugTemplateOutput:Z

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const v0, 0x20c49b

    iput v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    const-string v0, "file.encoding"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    sget-object p2, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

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

.method public static loadGroup(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    return-object p0
.end method

.method public static loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 1

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroupLoader;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static loadGroup(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    return-object p0
.end method

.method public static loadInterface(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroupInterface;
    .locals 1

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lorg/antlr/stringtemplate/StringTemplateGroupLoader;->loadInterface(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static registerDefaultLexer(Ljava/lang/Class;)V
    .locals 0

    sput-object p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->defaultTemplateLexerClass:Ljava/lang/Class;

    return-void
.end method

.method public static registerGroupLoader(Lorg/antlr/stringtemplate/StringTemplateGroupLoader;)V
    .locals 0

    sput-object p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    return-void
.end method


# virtual methods
.method protected checkRefreshInterval()V
    .locals 4

    iget-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    sub-long/2addr v0, v2

    iget v2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    return-void
.end method

.method public createStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    new-instance p0, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {p0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    return-object p0
.end method

.method public defineImplicitRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 2

    const-string v0, ""

    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public defineMap(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public defineRegionTemplate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMangledRegionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setIsRegion(Z)V

    invoke-virtual {p0, p4}, Lorg/antlr/stringtemplate/StringTemplate;->setRegionDefType(I)V

    return-object p0
.end method

.method public defineRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getOutermostName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2, p3, p4}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineRegionTemplate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getOutermostEnclosingInstance()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->addRegionName(Ljava/lang/String;)V

    return-object p0
.end method

.method public declared-synchronized defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_0

    const/16 v0, 0x2e

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot have \'.\' in template names"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->createStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {v0, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setNativeGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {v0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    invoke-virtual {v0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setErrorListener(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public declared-synchronized defineTemplateAlias(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 2

    const-string v0, "cannot alias "

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getTemplateDefinition(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " to undefined template: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_1
    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public doNotEmitDebugStringsForTemplate(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public emitDebugStartStopStrings(Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->debugTemplateOutput:Z

    return-void
.end method

.method public emitTemplateStartDebugString(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "if"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "else"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    const-string v0, "."

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-string p0, ""

    :goto_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ">"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Lorg/antlr/stringtemplate/StringTemplateWriter;->write(Ljava/lang/String;)I

    return-void
.end method

.method public emitTemplateStopDebugString(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "if"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "else"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    const-string v0, "."

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-string p0, ""

    :goto_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "</"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ">"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Lorg/antlr/stringtemplate/StringTemplateWriter;->write(Ljava/lang/String;)I

    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_0
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "StringTemplate: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    if-nez v0, :cond_1

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/AttributeRenderer;

    if-nez v0, :cond_2

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getEmbeddedInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-string v0, "super."

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p2

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p2

    :goto_0
    invoke-virtual {p2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {p2, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    return-object p2
.end method

.method public getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    return-object p0
.end method

.method public getFileCharEncoding()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    return-object p0
.end method

.method public getFileNameFromTemplateName(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ".st"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getGroupHierarchyStackString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    :goto_0
    if-eqz p0, :cond_0

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;
    .locals 2

    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "Invalid file character encoding: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getInstanceOf(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceOf(Ljava/lang/String;Ljava/util/Map;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplate;->attributes:Ljava/util/Map;

    return-object p0
.end method

.method protected getInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMangledRegionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "region__"

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, "__"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMap(Ljava/lang/String;)Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    if-nez v0, :cond_1

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_2

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getRefreshInterval()I
    .locals 0

    iget p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    return p0
.end method

.method public getRootDir()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    return-object p0
.end method

.method public getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;
    .locals 4

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->userSpecifiedWriter:Ljava/lang/Class;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :try_start_0
    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$java$io$Writer:Ljava/lang/Class;

    if-nez v2, :cond_0

    const-string v2, "java.io.Writer"

    invoke-static {v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$java$io$Writer:Ljava/lang/Class;

    :cond_0
    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/StringTemplateWriter;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "problems getting StringTemplateWriter"

    invoke-virtual {p0, v1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    new-instance v0, Lorg/antlr/stringtemplate/AutoIndentWriter;

    invoke-direct {v0, p1}, Lorg/antlr/stringtemplate/AutoIndentWriter;-><init>(Ljava/io/Writer;)V

    :cond_2
    return-object v0
.end method

.method public getSuperGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-object p0
.end method

.method public declared-synchronized getTemplateDefinition(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/antlr/stringtemplate/StringTemplate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public getTemplateLexerClass()Ljava/lang/Class;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->defaultTemplateLexerClass:Ljava/lang/Class;

    return-object p0
.end method

.method public getTemplateNameFromFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string p0, ".st"

    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public declared-synchronized getTemplateNames()Ljava/util/Set;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method public getUnMangledTemplateName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string p0, "region__"

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const-string v0, "__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public implementInterface(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToInterfaceMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->implementInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V

    return-void

    :cond_0
    invoke-static {p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadInterface(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToInterfaceMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->implementInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V

    return-void

    :cond_1
    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-nez p1, :cond_2

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const-string p1, "no group loader registered"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method

.method public implementInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public isDefined(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_0
    return v0
.end method

.method public declared-synchronized isDefinedInThisGroup(Ljava/lang/String;)Z
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/antlr/stringtemplate/StringTemplate;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->isRegion()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getRegionDefType()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v2, :cond_0

    monitor-exit p0

    return v0

    :cond_0
    monitor-exit p0

    return v2

    :cond_1
    monitor-exit p0

    return v0

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method protected loadTemplate(Ljava/lang/String;Ljava/io/BufferedReader;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0x12c

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    :goto_0
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "no text in template \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method protected loadTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;

    move-result-object v1

    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadTemplate(Ljava/lang/String;Ljava/io/BufferedReader;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-object p1, v0

    move-object v0, v2

    goto :goto_0

    :catch_1
    move-object p1, v0

    :goto_0
    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "Cannot close template file: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    :cond_0
    :goto_1
    return-object p1
.end method

.method protected loadTemplateFromBeneathRootDirOrCLASSPATH(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 6

    const-string v0, "Cannot close template file: "

    const-string v1, "Problem reading template file: "

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getTemplateNameFromFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    if-nez v3, :cond_4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    :cond_0
    const/4 v4, 0x0

    if-nez v3, :cond_1

    return-object v4

    :cond_1
    :try_start_0
    new-instance v5, Ljava/io/BufferedReader;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0, v2, v5}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadTemplate(Ljava/lang/String;Ljava/io/BufferedReader;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_2

    :catch_1
    move-exception v2

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v2

    move-object v5, v4

    :goto_1
    :try_start_3
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v5, :cond_2

    :try_start_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_3
    move-exception v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    :goto_2
    return-object v4

    :catchall_1
    move-exception v1

    move-object v4, v5

    :goto_3
    if-eqz v4, :cond_3

    :try_start_5
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_4

    :catch_4
    move-exception v2

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_3
    :goto_4
    throw v1

    :cond_4
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public lookupTemplate(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized lookupTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-string v0, "Can\'t find template "

    const-string v1, "; context is "

    monitor-enter p0

    :try_start_0
    const-string v2, "super."

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " has no super group; invalid template: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->checkRefreshInterval()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplate;

    if-nez v2, :cond_6

    iget-boolean v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    if-nez v3, :cond_2

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getFileNameFromTemplateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadTemplateFromBeneathRootDirOrCLASSPATH(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    :cond_2
    if-nez v2, :cond_3

    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz v3, :cond_3

    invoke-virtual {v3, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    :cond_3
    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    if-eqz v2, :cond_4

    invoke-interface {v3, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    sget-object v2, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-interface {v3, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, ""

    if-eqz p1, :cond_5

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_5
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getGroupHierarchyStackString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "; group hierarchy is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getFileNameFromTemplateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v2, p1, :cond_7

    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :cond_7
    :goto_0
    monitor-exit p0

    return-object v2

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_1
.end method

.method protected parseGroup(Ljava/io/Reader;)V
    .locals 3

    :try_start_0
    new-instance v0, Lorg/antlr/stringtemplate/language/GroupLexer;

    invoke-direct {v0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Ljava/io/Reader;)V

    new-instance p1, Lorg/antlr/stringtemplate/language/GroupParser;

    invoke-direct {p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;-><init>(Lantlr/TokenStream;)V

    invoke-virtual {p1, p0}, Lorg/antlr/stringtemplate/language/GroupParser;->group(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "<unknown>"

    :goto_0
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "problem parsing group "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public registerRenderer(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    :cond_0
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setAttributeRenderers(Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    return-void
.end method

.method public setErrorListener(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    return-void
.end method

.method public setFileCharEncoding(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    return-void
.end method

.method public setRefreshInterval(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    return-void
.end method

.method public setRootDir(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    return-void
.end method

.method public setStringTemplateWriter(Ljava/lang/Class;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->userSpecifiedWriter:Ljava/lang/Class;

    return-void
.end method

.method public setSuperGroup(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void

    :cond_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void

    :cond_1
    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-nez p1, :cond_2

    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const-string p1, "no group loader registered"

    invoke-interface {p0, p1, v1}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method

.method public setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Z)Ljava/lang/String;
    .locals 7

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "group "

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ";\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-instance v2, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v3, "$args;separator=\",\"$"

    invoke-direct {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/StringTemplate;

    sget-object v5, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;

    if-eq v4, v5, :cond_0

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    const-string v5, "args"

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v5, "("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz p1, :cond_1

    const-string v3, " ::= <<"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplate()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, ">>\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_1
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected verifyInterfaceImplementations()V
    .locals 8

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    invoke-virtual {v1, p0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getMissingTemplates(Lorg/antlr/stringtemplate/StringTemplateGroup;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, p0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getMismatchedTemplates(Lorg/antlr/stringtemplate/StringTemplateGroup;)Ljava/util/List;

    move-result-object v3

    const-string v4, " does not satisfy interface "

    const-string v5, "group "

    if-eqz v2, :cond_0

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, ": missing templates "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    :cond_0
    if-eqz v3, :cond_1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ": mismatched arguments on these templates "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
