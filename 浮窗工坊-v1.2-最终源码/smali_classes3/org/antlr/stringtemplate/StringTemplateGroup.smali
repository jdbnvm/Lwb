.class public Lorg/antlr/stringtemplate/StringTemplateGroup;
.super Ljava/lang/Object;
.source "StringTemplateGroup.java"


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

    .line 79
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$DefaultTemplateLexer:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.antlr.stringtemplate.language.DefaultTemplateLexer"

    invoke-static {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$DefaultTemplateLexer:Ljava/lang/Class;

    :cond_0
    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->defaultTemplateLexerClass:Ljava/lang/Class;

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    .line 90
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToInterfaceMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 168
    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    .line 175
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplateGroup$1;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/StringTemplateGroup$1;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    .line 191
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 4

    .line 240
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

    .line 248
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-direct {p0, p1, p2, v0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 2

    const/4 v0, 0x0

    .line 252
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 2

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    .line 84
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    .line 95
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    .line 98
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    .line 118
    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->debugTemplateOutput:Z

    .line 173
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const v0, 0x20c49b

    .line 195
    iput v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    const-wide/16 v0, 0x0

    .line 196
    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    .line 201
    const-string v0, "file.encoding"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    const/4 v0, 0x1

    .line 264
    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    if-nez p2, :cond_0

    .line 267
    sget-object p2, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    if-nez p2, :cond_0

    const-string p2, "org.antlr.stringtemplate.language.AngleBracketTemplateLexer"

    invoke-static {p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    sput-object p2, Lorg/antlr/stringtemplate/StringTemplateGroup;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    .line 269
    :cond_0
    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    if-eqz p3, :cond_1

    .line 271
    iput-object p3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    .line 273
    :cond_1
    invoke-virtual {p0, p4}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    .line 274
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->parseGroup(Ljava/io/Reader;)V

    .line 275
    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->verifyInterfaceImplementations()V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 3

    .line 244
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

    .line 222
    invoke-direct {p0, p1, v0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1

    const/4 v0, 0x0

    .line 226
    invoke-direct {p0, p1, v0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 207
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

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    .line 84
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    .line 95
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    .line 98
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    .line 118
    iput-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->debugTemplateOutput:Z

    .line 173
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const v0, 0x20c49b

    .line 195
    iput v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    const-wide/16 v0, 0x0

    .line 196
    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    .line 201
    const-string v0, "file.encoding"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    .line 211
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    .line 212
    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    .line 213
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    .line 214
    sget-object p2, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    iput-object p3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 79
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

    .line 955
    invoke-static {p0, v0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    return-object p0
.end method

.method public static loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 1

    .line 968
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-eqz v0, :cond_0

    .line 969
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

    .line 961
    invoke-static {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    return-object p0
.end method

.method public static loadInterface(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroupInterface;
    .locals 1

    .line 975
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-eqz v0, :cond_0

    .line 976
    invoke-interface {v0, p0}, Lorg/antlr/stringtemplate/StringTemplateGroupLoader;->loadInterface(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static registerDefaultLexer(Ljava/lang/Class;)V
    .locals 0

    .line 947
    sput-object p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->defaultTemplateLexerClass:Ljava/lang/Class;

    return-void
.end method

.method public static registerGroupLoader(Lorg/antlr/stringtemplate/StringTemplateGroupLoader;)V
    .locals 0

    .line 951
    sput-object p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    return-void
.end method


# virtual methods
.method protected checkRefreshInterval()V
    .locals 4

    .line 524
    iget-boolean v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    if-eqz v0, :cond_0

    return-void

    .line 527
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

    .line 531
    :cond_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 532
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->lastCheckedDisk:J

    return-void
.end method

.method public createStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    .line 380
    new-instance p0, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {p0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    return-object p0
.end method

.method public defineImplicitRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 2

    .line 725
    const-string v0, ""

    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public defineMap(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    .line 943
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public defineRegionTemplate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    .line 691
    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMangledRegionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 693
    invoke-virtual {p0, p1, p3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    const/4 p1, 0x1

    .line 694
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setIsRegion(Z)V

    .line 695
    invoke-virtual {p0, p4}, Lorg/antlr/stringtemplate/StringTemplate;->setRegionDefType(I)V

    return-object p0
.end method

.method public defineRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    .line 705
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getOutermostName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2, p3, p4}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineRegionTemplate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    .line 710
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

    .line 672
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    .line 673
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot have \'.\' in template names"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 675
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->createStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    .line 676
    invoke-virtual {v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    .line 677
    invoke-virtual {v0, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    .line 678
    invoke-virtual {v0, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setNativeGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    .line 679
    invoke-virtual {v0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V

    .line 680
    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    invoke-virtual {v0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setErrorListener(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V

    .line 681
    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 682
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

    .line 748
    :try_start_0
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getTemplateDefinition(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    if-nez v1, :cond_0

    .line 750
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

    .line 751
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 753
    :cond_0
    :try_start_1
    iget-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 754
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

    .line 1009
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 1010
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    .line 1012
    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public emitDebugStartStopStrings(Z)V
    .locals 0

    .line 1005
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

    .line 1019
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 1023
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

    .line 1024
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    const-string v0, "."

    if-eqz p0, :cond_1

    .line 1025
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

    .line 1028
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

    .line 1031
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

    .line 1039
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->noDebugStartStopStrings:Ljava/util/Set;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 1043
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

    .line 1044
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    const-string v0, "."

    if-eqz p0, :cond_1

    .line 1045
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

    .line 1048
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

    .line 1051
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

    .line 982
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    .line 986
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    if-eqz p0, :cond_0

    .line 987
    invoke-interface {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 990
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

    .line 992
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;
    .locals 1

    .line 894
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    if-nez v0, :cond_1

    .line 895
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 899
    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getAttributeRenderer(Ljava/lang/Class;)Lorg/antlr/stringtemplate/AttributeRenderer;

    move-result-object p0

    return-object p0

    .line 902
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/AttributeRenderer;

    if-nez v0, :cond_2

    .line 905
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz p0, :cond_2

    .line 907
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

    .line 428
    const-string v0, "super."

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 433
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p2

    goto :goto_0

    .line 436
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p2

    .line 440
    :goto_0
    invoke-virtual {p2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    .line 441
    invoke-virtual {p2, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    return-object p2
.end method

.method public getErrorListener()Lorg/antlr/stringtemplate/StringTemplateErrorListener;
    .locals 0

    .line 841
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    return-object p0
.end method

.method public getFileCharEncoding()Ljava/lang/String;
    .locals 0

    .line 658
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    return-object p0
.end method

.method public getFileNameFromTemplateName(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 605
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

    .line 361
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    :goto_0
    if-eqz p0, :cond_0

    const/4 v1, 0x0

    .line 364
    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 365
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    goto :goto_0

    .line 367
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

    .line 649
    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 652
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

    .line 404
    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceOf(Ljava/lang/String;Ljava/util/Map;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    .line 412
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    .line 413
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

    .line 392
    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 394
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMangledRegionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 736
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

    .line 926
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->maps:Ljava/util/Map;

    if-nez v0, :cond_1

    .line 927
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 930
    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 932
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_2

    .line 933
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz p0, :cond_2

    .line 934
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 290
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getRefreshInterval()I
    .locals 0

    .line 823
    iget p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    return p0
.end method

.method public getRootDir()Ljava/lang/String;
    .locals 0

    .line 371
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    return-object p0
.end method

.method public getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;
    .locals 4

    .line 856
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->userSpecifiedWriter:Ljava/lang/Class;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 858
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

    .line 860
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

    .line 863
    const-string v1, "problems getting StringTemplateWriter"

    invoke-virtual {p0, v1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 867
    new-instance v0, Lorg/antlr/stringtemplate/AutoIndentWriter;

    invoke-direct {v0, p1}, Lorg/antlr/stringtemplate/AutoIndentWriter;-><init>(Ljava/io/Writer;)V

    :cond_2
    return-object v0
.end method

.method public getSuperGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 0

    .line 356
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-object p0
.end method

.method public declared-synchronized getTemplateDefinition(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    monitor-enter p0

    .line 773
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

    .line 283
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    if-eqz p0, :cond_0

    return-object p0

    .line 286
    :cond_0
    sget-object p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->defaultTemplateLexerClass:Ljava/lang/Class;

    return-object p0
.end method

.method public getTemplateNameFromFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 614
    const-string p0, ".st"

    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 v0, 0x0

    .line 616
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public declared-synchronized getTemplateNames()Ljava/util/Set;
    .locals 1

    monitor-enter p0

    .line 998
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

    .line 742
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

    .line 337
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToInterfaceMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    if-eqz v0, :cond_0

    .line 340
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->implementInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V

    return-void

    .line 343
    :cond_0
    invoke-static {p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadInterface(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 345
    sget-object v1, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToInterfaceMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->implementInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V

    return-void

    .line 349
    :cond_1
    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-nez p1, :cond_2

    .line 350
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const-string p1, "no group loader registered"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method

.method public implementInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    .locals 1

    .line 327
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    if-nez v0, :cond_0

    .line 328
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    .line 330
    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public isDefined(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 781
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

    .line 758
    :try_start_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/antlr/stringtemplate/StringTemplate;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 760
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->isRegion()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 762
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getRegionDefType()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v2, :cond_0

    .line 763
    monitor-exit p0

    return v0

    .line 766
    :cond_0
    monitor-exit p0

    return v2

    .line 768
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

    .line 540
    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 541
    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0x12c

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 542
    :goto_0
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 543
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 544
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 548
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 549
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 550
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

    .line 553
    :cond_1
    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method protected loadTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 3

    const/4 v0, 0x0

    .line 626
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 627
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;

    move-result-object v1

    .line 628
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 629
    :try_start_1
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadTemplate(Ljava/lang/String;Ljava/io/BufferedReader;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    .line 630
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

    .line 636
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    .line 639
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

    .line 563
    const-string v0, "Cannot close template file: "

    .line 0
    const-string v1, "Problem reading template file: "

    .line 564
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getTemplateNameFromFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 566
    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    if-nez v3, :cond_4

    .line 567
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 568
    invoke-virtual {v3, p1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    if-nez v3, :cond_0

    .line 570
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 571
    invoke-virtual {v3, p1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    :cond_0
    const/4 v4, 0x0

    if-nez v3, :cond_1

    return-object v4

    .line 578
    :cond_1
    :try_start_0
    new-instance v5, Ljava/io/BufferedReader;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 579
    :try_start_1
    invoke-virtual {p0, v2, v5}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadTemplate(Ljava/lang/String;Ljava/io/BufferedReader;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 587
    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    .line 590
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

    .line 582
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

    .line 587
    :try_start_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_3
    move-exception v1

    .line 590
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

    .line 587
    :try_start_5
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_4

    :catch_4
    move-exception v2

    .line 590
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 591
    :cond_3
    :goto_4
    throw v1

    .line 597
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

    .line 520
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

    .line 458
    :try_start_0
    const-string v2, "super."

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 459
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    .line 460
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 461
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 462
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 469
    monitor-exit p0

    return-object p1

    .line 471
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

    .line 474
    :cond_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->checkRefreshInterval()V

    .line 475
    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplate;

    if-nez v2, :cond_6

    .line 478
    iget-boolean v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templatesDefinedInGroupFile:Z

    if-nez v3, :cond_2

    .line 480
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getFileNameFromTemplateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadTemplateFromBeneathRootDirOrCLASSPATH(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    :cond_2
    if-nez v2, :cond_3

    .line 482
    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz v3, :cond_3

    .line 484
    invoke-virtual {v3, p2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getInstanceOf(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 488
    invoke-virtual {v2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    .line 499
    :cond_3
    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    if-eqz v2, :cond_4

    .line 495
    invoke-interface {v3, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 499
    :cond_4
    sget-object v2, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-interface {v3, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    const-string v2, ""

    if-eqz p1, :cond_5

    .line 502
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 505
    :cond_5
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getGroupHierarchyStackString()Ljava/lang/String;

    move-result-object p1

    .line 506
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

    .line 507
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

    .line 512
    :cond_6
    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v2, p1, :cond_7

    .line 513
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 516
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

    .line 790
    :try_start_0
    new-instance v0, Lorg/antlr/stringtemplate/language/GroupLexer;

    invoke-direct {v0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Ljava/io/Reader;)V

    .line 791
    new-instance p1, Lorg/antlr/stringtemplate/language/GroupParser;

    invoke-direct {p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;-><init>(Lantlr/TokenStream;)V

    .line 792
    invoke-virtual {p1, p0}, Lorg/antlr/stringtemplate/language/GroupParser;->group(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 797
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 798
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 797
    :cond_0
    const-string v0, "<unknown>"

    .line 800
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

    .line 884
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 885
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    .line 887
    :cond_0
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setAttributeRenderers(Ljava/util/Map;)V
    .locals 0

    .line 877
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->attributeRenderers:Ljava/util/Map;

    return-void
.end method

.method public setErrorListener(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 0

    .line 837
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    return-void
.end method

.method public setFileCharEncoding(Ljava/lang/String;)V
    .locals 0

    .line 662
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->fileCharEncoding:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->name:Ljava/lang/String;

    return-void
.end method

.method public setRefreshInterval(I)V
    .locals 0

    .line 833
    iput p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->refreshIntervalInSeconds:I

    return-void
.end method

.method public setRootDir(Ljava/lang/String;)V
    .locals 0

    .line 375
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->rootDir:Ljava/lang/String;

    return-void
.end method

.method public setStringTemplateWriter(Ljava/lang/Class;)V
    .locals 0

    .line 848
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->userSpecifiedWriter:Ljava/lang/Class;

    return-void
.end method

.method public setSuperGroup(Ljava/lang/String;)V
    .locals 2

    .line 306
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz v0, :cond_0

    .line 309
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void

    .line 313
    :cond_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templateLexerClass:Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 315
    sget-object v1, Lorg/antlr/stringtemplate/StringTemplateGroup;->nameToGroupMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    return-void

    .line 319
    :cond_1
    sget-object p1, Lorg/antlr/stringtemplate/StringTemplateGroup;->groupLoader:Lorg/antlr/stringtemplate/StringTemplateGroupLoader;

    if-nez p1, :cond_2

    .line 320
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const-string p1, "no group loader registered"

    invoke-interface {p0, p1, v1}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method

.method public setSuperGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->superGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 1056
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Z)Ljava/lang/String;
    .locals 7

    .line 1060
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 1061
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 1062
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1063
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1064
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1065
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

    .line 1066
    new-instance v2, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v3, "$args;separator=\",\"$"

    invoke-direct {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Ljava/lang/String;)V

    .line 1067
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1068
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1069
    iget-object v4, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->templates:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/StringTemplate;

    .line 1070
    sget-object v5, Lorg/antlr/stringtemplate/StringTemplateGroup;->NOT_FOUND_ST:Lorg/antlr/stringtemplate/StringTemplate;

    if-eq v4, v5, :cond_0

    .line 1071
    invoke-virtual {v2}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    .line 1072
    const-string v5, "args"

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1073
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

    .line 1075
    const-string v3, " ::= <<"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1076
    invoke-virtual {v4}, Lorg/antlr/stringtemplate/StringTemplate;->getTemplate()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1077
    const-string v3, ">>\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_1
    const/16 v3, 0xa

    .line 1080
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 1084
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected verifyInterfaceImplementations()V
    .locals 8

    const/4 v0, 0x0

    .line 806
    :goto_0
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 807
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroup;->interfaces:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    .line 809
    invoke-virtual {v1, p0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getMissingTemplates(Lorg/antlr/stringtemplate/StringTemplateGroup;)Ljava/util/List;

    move-result-object v2

    .line 810
    invoke-virtual {v1, p0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getMismatchedTemplates(Lorg/antlr/stringtemplate/StringTemplateGroup;)Ljava/util/List;

    move-result-object v3

    .line 811
    const-string v4, " does not satisfy interface "

    const-string v5, "group "

    if-eqz v2, :cond_0

    .line 812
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

    .line 816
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
