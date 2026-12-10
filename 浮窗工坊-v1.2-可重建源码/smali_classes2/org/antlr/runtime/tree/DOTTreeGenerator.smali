.class public Lorg/antlr/runtime/tree/DOTTreeGenerator;
.super Ljava/lang/Object;
.source "DOTTreeGenerator.java"


# static fields
.field public static _edgeST:Lorg/antlr/stringtemplate/StringTemplate;

.field public static _nodeST:Lorg/antlr/stringtemplate/StringTemplate;

.field public static _treeST:Lorg/antlr/stringtemplate/StringTemplate;


# instance fields
.field nodeNumber:I

.field nodeToNumberMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 55
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v1, "digraph {\n\n\tordering=out;\n\tranksep=.4;\n\tbgcolor=\"lightgrey\"; node [shape=box, fixedsize=false, fontsize=12, fontname=\"Helvetica-bold\", fontcolor=\"blue\"\n\t\twidth=.25, height=.25, color=\"black\", fillcolor=\"white\", style=\"filled, solid, bold\"];\n\tedge [arrowsize=.5, color=\"black\", style=\"bold\"]\n\n  $nodes$\n  $edges$\n}\n"

    invoke-direct {v0, v1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->_treeST:Lorg/antlr/stringtemplate/StringTemplate;

    .line 67
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v1, "$name$ [label=\"$text$\"];\n"

    invoke-direct {v0, v1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->_nodeST:Lorg/antlr/stringtemplate/StringTemplate;

    .line 70
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v1, "$parent$ -> $child$ // \"$parentText$\" -> \"$childText$\"\n"

    invoke-direct {v0, v1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->_edgeST:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeToNumberMap:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 77
    iput v0, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeNumber:I

    return-void
.end method


# virtual methods
.method protected fixString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_1

    .line 212
    const-string p0, "\""

    const-string v0, "\\\\\""

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 213
    const-string p1, "\\t"

    const-string v0, "    "

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 214
    const-string p1, "\\n"

    const-string v0, "\\\\n"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 215
    const-string p1, "\\r"

    const-string v0, "\\\\r"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 216
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x14

    if-le p1, v0, :cond_0

    .line 217
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "..."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0

    :cond_1
    return-object p1
.end method

.method protected getNodeNumber(Ljava/lang/Object;)I
    .locals 2

    .line 195
    iget-object v0, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeToNumberMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 197
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 200
    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeToNumberMap:Ljava/util/HashMap;

    iget v1, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeNumber:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    iget p1, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeNumber:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeNumber:I

    return p1
.end method

.method protected getNodeST(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 3

    .line 185
    invoke-interface {p1, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 186
    sget-object v0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->_nodeST:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->getNodeNumber(Ljava/lang/Object;)I

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 188
    const-string v1, "name"

    invoke-virtual {v0, v1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 190
    const-string p2, "text"

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->fixString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public toDOT(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 2

    .line 101
    sget-object v0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->_treeST:Lorg/antlr/stringtemplate/StringTemplate;

    sget-object v1, Lorg/antlr/runtime/tree/DOTTreeGenerator;->_edgeST:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->toDOT(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplate;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public toDOT(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplate;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    .line 84
    invoke-virtual {p3}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p3

    const/4 p4, 0x0

    .line 85
    iput p4, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeNumber:I

    .line 86
    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->toDOTDefineNodes(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 87
    iput p4, p0, Lorg/antlr/runtime/tree/DOTTreeGenerator;->nodeNumber:I

    .line 88
    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->toDOTDefineEdges(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;)V

    return-object p3
.end method

.method public toDOT(Lorg/antlr/runtime/tree/Tree;)Lorg/antlr/stringtemplate/StringTemplate;
    .locals 1

    .line 122
    new-instance v0, Lorg/antlr/runtime/tree/CommonTreeAdaptor;

    invoke-direct {v0}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->toDOT(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method protected toDOTDefineEdges(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 10

    if-eqz p1, :cond_0

    .line 159
    invoke-interface {p2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 166
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->getNodeNumber(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 169
    invoke-interface {p2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_0

    .line 171
    invoke-interface {p2, p1, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v5

    .line 172
    invoke-interface {p2, v5}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 173
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->getNodeNumber(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 174
    sget-object v8, Lorg/antlr/runtime/tree/DOTTreeGenerator;->_edgeST:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v8}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v8

    .line 175
    const-string v9, "parent"

    invoke-virtual {v8, v9, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 176
    const-string v9, "child"

    invoke-virtual {v8, v9, v7}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 177
    const-string v7, "parentText"

    invoke-virtual {p0, v3}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->fixString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7, v9}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 178
    const-string v7, "childText"

    invoke-virtual {p0, v6}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->fixString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v7, v6}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 179
    const-string v6, "edges"

    invoke-virtual {p3, v6, v8}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 180
    invoke-virtual {p0, v5, p2, p3}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->toDOTDefineEdges(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected toDOTDefineNodes(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 5

    if-eqz p1, :cond_0

    .line 132
    invoke-interface {p2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {p0, p2, p1}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->getNodeST(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    .line 141
    const-string v2, "nodes"

    invoke-virtual {p3, v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 145
    invoke-interface {p2, p1, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    .line 146
    invoke-virtual {p0, p2, v3}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->getNodeST(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v4

    .line 147
    invoke-virtual {p3, v2, v4}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 148
    invoke-virtual {p0, v3, p2, p3}, Lorg/antlr/runtime/tree/DOTTreeGenerator;->toDOTDefineNodes(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeAdaptor;Lorg/antlr/stringtemplate/StringTemplate;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
