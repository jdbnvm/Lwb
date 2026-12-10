.class public Lorg/antlr/runtime/tree/TreeWizard;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;,
        Lorg/antlr/runtime/tree/TreeWizard$WildcardTreePattern;,
        Lorg/antlr/runtime/tree/TreeWizard$TreePattern;,
        Lorg/antlr/runtime/tree/TreeWizard$Visitor;,
        Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;
    }
.end annotation


# instance fields
.field protected adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field protected tokenNameToTypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/antlr/runtime/tree/TreeAdaptor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeWizard;->tokenNameToTypeMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;[Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-virtual {p0, p2}, Lorg/antlr/runtime/tree/TreeWizard;->computeTokenTypes([Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeWizard;->tokenNameToTypeMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lorg/antlr/runtime/tree/CommonTreeAdaptor;

    invoke-direct {v0}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/antlr/runtime/tree/TreeWizard;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;[Ljava/lang/String;)V

    return-void
.end method

.method protected static _equals(Ljava/lang/Object;Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    invoke-interface {p2, p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {p2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v2

    if-eq v1, v2, :cond_0

    return v0

    :cond_0
    invoke-interface {p2, p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-interface {p2, p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {p2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v2

    if-eq v1, v2, :cond_2

    return v0

    :cond_2
    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_4

    invoke-interface {p2, p0, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p2, p1, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4, p2}, Lorg/antlr/runtime/tree/TreeWizard;->_equals(Ljava/lang/Object;Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;)Z

    move-result v3

    if-nez v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    return v0
.end method

.method public static equals(Ljava/lang/Object;Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeWizard;->_equals(Ljava/lang/Object;Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method protected _index(Ljava/lang/Object;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, p1, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2, p2}, Lorg/antlr/runtime/tree/TreeWizard;->_index(Ljava/lang/Object;Ljava/util/Map;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected _parse(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeWizard$TreePattern;Ljava/util/Map;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lorg/antlr/runtime/tree/TreeWizard$TreePattern;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lorg/antlr/runtime/tree/TreeWizard$WildcardTreePattern;

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->getType()I

    move-result v2

    if-eq v1, v2, :cond_0

    return v0

    :cond_0
    iget-boolean v1, p2, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->hasTextArg:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    iget-object v1, p2, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->label:Ljava/lang/String;

    if-eqz v1, :cond_2

    if-eqz p3, :cond_2

    iget-object v1, p2, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->label:Ljava/lang/String;

    invoke-interface {p3, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->getChildCount()I

    move-result v2

    if-eq v1, v2, :cond_3

    return v0

    :cond_3
    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_5

    iget-object v3, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, p1, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->getChild(I)Lorg/antlr/runtime/tree/Tree;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    invoke-virtual {p0, v3, v4, p3}, Lorg/antlr/runtime/tree/TreeWizard;->_parse(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeWizard$TreePattern;Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_4

    return v0

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    const/4 p0, 0x1

    return p0

    :cond_6
    return v0
.end method

.method protected _visit(Ljava/lang/Object;Ljava/lang/Object;IILorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V
    .locals 6

    if-eqz p1, :cond_1

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v0

    if-ne v0, p4, :cond_0

    const/4 v0, 0x0

    invoke-interface {p5, p1, p2, p3, v0}, Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;->visit(Ljava/lang/Object;Ljava/lang/Object;ILjava/util/Map;)V

    :cond_0
    iget-object p2, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result p2

    const/4 p3, 0x0

    move v3, p3

    :goto_0
    if-ge v3, p2, :cond_1

    iget-object p3, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p3, p1, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, p0

    move-object v2, p1

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lorg/antlr/runtime/tree/TreeWizard;->_visit(Ljava/lang/Object;Ljava/lang/Object;IILorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public computeTokenTypes([Ljava/lang/String;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_0

    const/4 v0, 0x4

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    aget-object v1, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public create(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-direct {v0, p1}, Lorg/antlr/runtime/tree/TreePatternLexer;-><init>(Ljava/lang/String;)V

    new-instance p1, Lorg/antlr/runtime/tree/TreePatternParser;

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-direct {p1, v0, p0, v1}, Lorg/antlr/runtime/tree/TreePatternParser;-><init>(Lorg/antlr/runtime/tree/TreePatternLexer;Lorg/antlr/runtime/tree/TreeWizard;Lorg/antlr/runtime/tree/TreeAdaptor;)V

    invoke-virtual {p1}, Lorg/antlr/runtime/tree/TreePatternParser;->pattern()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeWizard;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-static {p1, p2, p0}, Lorg/antlr/runtime/tree/TreeWizard;->_equals(Ljava/lang/Object;Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;)Z

    move-result p0

    return p0
.end method

.method public find(Ljava/lang/Object;I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I)",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lorg/antlr/runtime/tree/TreeWizard$1;

    invoke-direct {v1, p0, v0}, Lorg/antlr/runtime/tree/TreeWizard$1;-><init>(Lorg/antlr/runtime/tree/TreeWizard;Ljava/util/List;)V

    invoke-virtual {p0, p1, p2, v1}, Lorg/antlr/runtime/tree/TreeWizard;->visit(Ljava/lang/Object;ILorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V

    return-object v0
.end method

.method public find(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-direct {v1, p2}, Lorg/antlr/runtime/tree/TreePatternLexer;-><init>(Ljava/lang/String;)V

    new-instance p2, Lorg/antlr/runtime/tree/TreePatternParser;

    new-instance v2, Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;

    invoke-direct {v2}, Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;-><init>()V

    invoke-direct {p2, v1, p0, v2}, Lorg/antlr/runtime/tree/TreePatternParser;-><init>(Lorg/antlr/runtime/tree/TreePatternLexer;Lorg/antlr/runtime/tree/TreeWizard;Lorg/antlr/runtime/tree/TreeAdaptor;)V

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreePatternParser;->pattern()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->isNil()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lorg/antlr/runtime/tree/TreeWizard$WildcardTreePattern;

    if-eq v1, v2, :cond_0

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->getType()I

    move-result v1

    new-instance v2, Lorg/antlr/runtime/tree/TreeWizard$2;

    invoke-direct {v2, p0, p2, v0}, Lorg/antlr/runtime/tree/TreeWizard$2;-><init>(Lorg/antlr/runtime/tree/TreeWizard;Lorg/antlr/runtime/tree/TreeWizard$TreePattern;Ljava/util/List;)V

    invoke-virtual {p0, p1, v1, v2}, Lorg/antlr/runtime/tree/TreeWizard;->visit(Ljava/lang/Object;ILorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public findFirst(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public findFirst(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTokenType(Ljava/lang/String;)I
    .locals 1

    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeWizard;->tokenNameToTypeMap:Ljava/util/Map;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method public index(Ljava/lang/Object;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/antlr/runtime/tree/TreeWizard;->_index(Ljava/lang/Object;Ljava/util/Map;)V

    return-object v0
.end method

.method public parse(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/antlr/runtime/tree/TreeWizard;->parse(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public parse(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    new-instance v0, Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-direct {v0, p2}, Lorg/antlr/runtime/tree/TreePatternLexer;-><init>(Ljava/lang/String;)V

    new-instance p2, Lorg/antlr/runtime/tree/TreePatternParser;

    new-instance v1, Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;

    invoke-direct {v1}, Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;-><init>()V

    invoke-direct {p2, v0, p0, v1}, Lorg/antlr/runtime/tree/TreePatternParser;-><init>(Lorg/antlr/runtime/tree/TreePatternLexer;Lorg/antlr/runtime/tree/TreeWizard;Lorg/antlr/runtime/tree/TreeAdaptor;)V

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreePatternParser;->pattern()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/runtime/tree/TreeWizard;->_parse(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeWizard$TreePattern;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public visit(Ljava/lang/Object;ILorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/antlr/runtime/tree/TreeWizard;->_visit(Ljava/lang/Object;Ljava/lang/Object;IILorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V

    return-void
.end method

.method public visit(Ljava/lang/Object;Ljava/lang/String;Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V
    .locals 3

    new-instance v0, Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-direct {v0, p2}, Lorg/antlr/runtime/tree/TreePatternLexer;-><init>(Ljava/lang/String;)V

    new-instance p2, Lorg/antlr/runtime/tree/TreePatternParser;

    new-instance v1, Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;

    invoke-direct {v1}, Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;-><init>()V

    invoke-direct {p2, v0, p0, v1}, Lorg/antlr/runtime/tree/TreePatternParser;-><init>(Lorg/antlr/runtime/tree/TreePatternLexer;Lorg/antlr/runtime/tree/TreeWizard;Lorg/antlr/runtime/tree/TreeAdaptor;)V

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreePatternParser;->pattern()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->isNil()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/antlr/runtime/tree/TreeWizard$WildcardTreePattern;

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p2}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->getType()I

    move-result v1

    new-instance v2, Lorg/antlr/runtime/tree/TreeWizard$3;

    invoke-direct {v2, p0, v0, p2, p3}, Lorg/antlr/runtime/tree/TreeWizard$3;-><init>(Lorg/antlr/runtime/tree/TreeWizard;Ljava/util/Map;Lorg/antlr/runtime/tree/TreeWizard$TreePattern;Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V

    invoke-virtual {p0, p1, v1, v2}, Lorg/antlr/runtime/tree/TreeWizard;->visit(Ljava/lang/Object;ILorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V

    :cond_0
    return-void
.end method
