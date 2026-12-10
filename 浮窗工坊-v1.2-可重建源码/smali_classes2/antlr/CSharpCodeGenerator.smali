.class public Lantlr/CSharpCodeGenerator;
.super Lantlr/CodeGenerator;
.source "CSharpCodeGenerator.java"


# static fields
.field protected static final NONUNIQUE:Ljava/lang/String;

.field public static final caseSizeThreshold:I = 0x7f

.field private static nameSpace:Lantlr/CSharpNameSpace;


# instance fields
.field private astTypes:Ljava/util/Vector;

.field astVarNumber:I

.field blockNestingLevel:I

.field commonExtraArgs:Ljava/lang/String;

.field commonExtraParams:Ljava/lang/String;

.field commonLocalVars:Ljava/lang/String;

.field currentASTResult:Ljava/lang/String;

.field currentRule:Lantlr/RuleBlock;

.field declaredASTVariables:Ljava/util/Hashtable;

.field exceptionThrown:Ljava/lang/String;

.field protected genAST:Z

.field labeledElementASTType:Ljava/lang/String;

.field labeledElementInit:Ljava/lang/String;

.field labeledElementType:Ljava/lang/String;

.field lt1Value:Ljava/lang/String;

.field saveIndexCreateLevel:I

.field protected saveText:Z

.field private semPreds:Lantlr/collections/impl/Vector;

.field protected syntacticPredLevel:I

.field throwNoViable:Ljava/lang/String;

.field treeVariableMap:Ljava/util/Hashtable;

.field usingCustomAST:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 107
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    sput-object v0, Lantlr/CSharpCodeGenerator;->NONUNIQUE:Ljava/lang/String;

    const/4 v0, 0x0

    .line 116
    sput-object v0, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 128
    invoke-direct {p0}, Lantlr/CodeGenerator;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    .line 70
    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    .line 73
    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 77
    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    .line 96
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    .line 101
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    const/4 v0, 0x1

    .line 104
    iput v0, p0, Lantlr/CSharpCodeGenerator;->astVarNumber:I

    .line 129
    new-instance v0, Lantlr/CSharpCharFormatter;

    invoke-direct {v0}, Lantlr/CSharpCharFormatter;-><init>()V

    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    return-void
.end method

.method private GenRuleInvocation(Lantlr/RuleRefElement;)V
    .locals 7

    .line 3128
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3131
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    const-string v1, ","

    if-eqz v0, :cond_2

    .line 3133
    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3134
    const-string v0, "true"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_0

    .line 3137
    :cond_0
    const-string v0, "false"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3139
    :goto_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 3140
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3145
    :cond_2
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3146
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 3147
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3151
    :cond_3
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v0

    check-cast v0, Lantlr/RuleSymbol;

    .line 3152
    iget-object v1, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 3155
    new-instance v1, Lantlr/ActionTransInfo;

    invoke-direct {v1}, Lantlr/ActionTransInfo;-><init>()V

    .line 3156
    iget-object v2, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0, v2, v3, v4, v1}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v2

    .line 3157
    iget-boolean v3, v1, Lantlr/ActionTransInfo;->assignToRoot:Z

    if-nez v3, :cond_4

    iget-object v1, v1, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 3159
    :cond_4
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, "Arguments of rule reference \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v4, "\' cannot set or ref #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v4}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v4}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v5

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    .line 3162
    :cond_5
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3165
    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    if-nez v0, :cond_7

    .line 3167
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "Rule \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\' accepts no arguments"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_1

    .line 3174
    :cond_6
    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 3176
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "Missing parameters on reference to rule "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 3179
    :cond_7
    :goto_1
    const-string p1, ");"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 3182
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p1, p1, Lantlr/TreeWalkerGrammar;

    if-eqz p1, :cond_8

    .line 3183
    const-string p1, "_t = retTree_;"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method private static OctalToUnicode(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x4

    .line 4043
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x27

    if-ne v1, v0, :cond_0

    const/16 v0, 0x5c

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v0, v3, :cond_0

    const/16 v0, 0x30

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-gt v0, v4, :cond_0

    const/16 v0, 0x37

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v0, v4, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v1, v0, :cond_0

    .line 4050
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x8

    invoke-static {p0, v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    .line 4052
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "\'\\x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, "\'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private declareSaveIndexVariableIfNeeded()V
    .locals 1

    .line 4070
    iget v0, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-nez v0, :cond_0

    .line 4072
    const-string v0, "int _saveIndex = 0;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 4073
    iget v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iput v0, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    :cond_0
    return-void
.end method

.method private genBitSet(Lantlr/collections/impl/BitSet;I)V
    .locals 6

    .line 922
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "private static long[] mk_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 923
    const-string v0, "{"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 924
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 925
    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->lengthInLongWords()I

    move-result v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    .line 927
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "long[] data = { "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->toStringOfWords()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "};"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 931
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "long[] data = new long["

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "];"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 932
    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->toPackedArray()[J

    move-result-object p1

    const/4 v0, 0x0

    .line 933
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_3

    add-int/lit8 v1, v0, 0x1

    .line 934
    array-length v2, p1

    if-eq v1, v2, :cond_2

    aget-wide v2, p1, v0

    aget-wide v4, p1, v1

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    .line 943
    :goto_1
    array-length v2, p1

    if-ge v1, v2, :cond_1

    aget-wide v2, p1, v1

    aget-wide v4, p1, v0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 948
    :cond_1
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "for (int i = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "; i<="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "; i++) { data[i]="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    aget-wide v3, p1, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, "L; }"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 936
    :cond_2
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "data["

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "]="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    aget-wide v3, p1, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, "L;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :goto_2
    move v0, v1

    goto :goto_0

    .line 955
    :cond_3
    :goto_3
    const-string p1, "return data;"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 956
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 957
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 959
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "public static readonly BitSet "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " = new BitSet(mk_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "());"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method private genBlockFinish(Lantlr/CSharpBlockFinishingInfo;Ljava/lang/String;)V
    .locals 2

    .line 981
    iget-boolean v0, p1, Lantlr/CSharpBlockFinishingInfo;->needAnErrorClause:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lantlr/CSharpBlockFinishingInfo;->generatedAnIf:Z

    if-nez v0, :cond_0

    iget-boolean v0, p1, Lantlr/CSharpBlockFinishingInfo;->generatedSwitch:Z

    if-eqz v0, :cond_2

    .line 984
    :cond_0
    iget-boolean v0, p1, Lantlr/CSharpBlockFinishingInfo;->generatedAnIf:Z

    const-string v1, "{"

    if-eqz v0, :cond_1

    .line 985
    const-string v0, "else"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 986
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 989
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 991
    :goto_0
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 992
    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 993
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 994
    const-string v0, "}"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 997
    :cond_2
    iget-object v0, p1, Lantlr/CSharpBlockFinishingInfo;->postscript:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 998
    iget-boolean v0, p1, Lantlr/CSharpBlockFinishingInfo;->needAnErrorClause:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p1, Lantlr/CSharpBlockFinishingInfo;->generatedSwitch:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p1, Lantlr/CSharpBlockFinishingInfo;->generatedAnIf:Z

    if-nez v0, :cond_4

    if-eqz p2, :cond_4

    .line 1002
    const-string v0, "throw"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "goto"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_3

    .line 1009
    iget-object p1, p1, Lantlr/CSharpBlockFinishingInfo;->postscript:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    .line 1004
    :cond_3
    iget-object p2, p1, Lantlr/CSharpBlockFinishingInfo;->postscript:Ljava/lang/String;

    const-string v0, "break;"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    add-int/lit8 p2, p2, 0x6

    .line 1005
    iget-object p1, p1, Lantlr/CSharpBlockFinishingInfo;->postscript:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1006
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    .line 1013
    :cond_4
    iget-object p1, p1, Lantlr/CSharpBlockFinishingInfo;->postscript:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private genElementAST(Lantlr/AlternativeElement;)V
    .locals 11

    .line 2174
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    const-string v1, "_in = "

    const-string v2, " "

    const-string v3, "_AST"

    const-string v4, "tmp"

    const/4 v5, 0x1

    const-string v6, ";"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-nez v0, :cond_0

    .line 2180
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_12

    .line 2182
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 2184
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lantlr/CSharpCodeGenerator;->astVarNumber:I

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2185
    iget v4, p0, Lantlr/CSharpCodeGenerator;->astVarNumber:I

    add-int/2addr v4, v5

    iput v4, p0, Lantlr/CSharpCodeGenerator;->astVarNumber:I

    .line 2187
    invoke-direct {p0, p1, v3}, Lantlr/CSharpCodeGenerator;->mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V

    .line 2189
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    .line 2194
    :cond_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_12

    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_12

    .line 2196
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    const/4 v7, 0x3

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getAutoGenType()I

    move-result v0

    if-eq v0, v7, :cond_2

    :cond_1
    move v0, v5

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 2204
    :goto_0
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getAutoGenType()I

    move-result v8

    if-eq v8, v7, :cond_3

    instance-of v7, p1, Lantlr/TokenRefElement;

    if-eqz v7, :cond_3

    move v0, v5

    .line 2208
    :cond_3
    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->hasSyntacticPredicate:Z

    .line 2214
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 2217
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v4

    .line 2218
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    .line 2223
    :cond_4
    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 2225
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lantlr/CSharpCodeGenerator;->astVarNumber:I

    invoke-virtual {v8, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2226
    iget v8, p0, Lantlr/CSharpCodeGenerator;->astVarNumber:I

    add-int/2addr v8, v5

    iput v8, p0, Lantlr/CSharpCodeGenerator;->astVarNumber:I

    move-object v10, v7

    move-object v7, v4

    move-object v4, v10

    :goto_1
    if-eqz v0, :cond_7

    .line 2233
    instance-of v8, p1, Lantlr/GrammarAtom;

    if-eqz v8, :cond_6

    .line 2235
    move-object v8, p1

    check-cast v8, Lantlr/GrammarAtom;

    .line 2236
    invoke-virtual {v8}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_5

    .line 2238
    invoke-virtual {v8}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, p1, v7, v8}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2243
    :cond_5
    iget-object v8, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p0, p1, v7, v8}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2249
    :cond_6
    iget-object v8, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p0, p1, v7, v8}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    .line 2255
    :cond_7
    :goto_2
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2258
    invoke-direct {p0, p1, v3}, Lantlr/CSharpCodeGenerator;->mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V

    .line 2259
    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v7, v7, Lantlr/TreeWalkerGrammar;

    if-eqz v7, :cond_8

    .line 2262
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v8, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v7, "_in = null;"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2275
    :cond_8
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v2

    const-string v7, " = "

    if-eqz v2, :cond_a

    .line 2277
    instance-of v2, p1, Lantlr/GrammarAtom;

    if-eqz v2, :cond_9

    .line 2279
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    move-object v8, p1

    check-cast v8, Lantlr/GrammarAtom;

    invoke-virtual {p0, v8, v4}, Lantlr/CSharpCodeGenerator;->getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_3

    .line 2283
    :cond_9
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->getASTCreateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2288
    :cond_a
    :goto_3
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_c

    if-eqz v0, :cond_c

    .line 2290
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 2291
    instance-of v2, p1, Lantlr/GrammarAtom;

    if-eqz v2, :cond_b

    .line 2293
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    move-object v4, p1

    check-cast v4, Lantlr/GrammarAtom;

    invoke-virtual {p0, v4, v0}, Lantlr/CSharpCodeGenerator;->getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_4

    .line 2297
    :cond_b
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->getASTCreateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2300
    :goto_4
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_c

    .line 2303
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2307
    :cond_c
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    if-eqz v0, :cond_12

    .line 2309
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getAutoGenType()I

    move-result v0

    const-string v1, ");"

    if-eq v0, v5, :cond_f

    const/4 v2, 0x2

    if-ne v0, v2, :cond_12

    .line 2320
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-nez v0, :cond_e

    instance-of v0, p1, Lantlr/GrammarAtom;

    if-eqz v0, :cond_d

    check-cast p1, Lantlr/GrammarAtom;

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_e

    .line 2325
    :cond_d
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "astFactory.makeASTRoot(ref currentAST, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    .line 2323
    :cond_e
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "astFactory.makeASTRoot(ref currentAST, (AST)"

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    .line 2312
    :cond_f
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-nez v0, :cond_11

    instance-of v0, p1, Lantlr/GrammarAtom;

    if-eqz v0, :cond_10

    check-cast p1, Lantlr/GrammarAtom;

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_11

    .line 2317
    :cond_10
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "astFactory.addASTChild(ref currentAST, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    .line 2315
    :cond_11
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "astFactory.addASTChild(ref currentAST, (AST)"

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_12
    return-void
.end method

.method private genErrorCatchForElement(Lantlr/AlternativeElement;)V
    .locals 3

    .line 2344
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2345
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    .line 2346
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-eqz v1, :cond_0

    .line 2347
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    invoke-static {v0}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2349
    :cond_0
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1, v0}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v0

    check-cast v0, Lantlr/RuleSymbol;

    if-nez v0, :cond_1

    .line 2351
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v2, "Enclosing rule not found!"

    invoke-virtual {v1, v2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 2353
    :cond_1
    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lantlr/RuleBlock;->findExceptionSpec(Ljava/lang/String;)Lantlr/ExceptionSpec;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2355
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2356
    const-string v0, "}"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2357
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorHandler(Lantlr/ExceptionSpec;)V

    :cond_2
    return-void
.end method

.method private genErrorHandler(Lantlr/ExceptionSpec;)V
    .locals 6

    const/4 v0, 0x0

    .line 2365
    :goto_0
    iget-object v1, p1, Lantlr/ExceptionSpec;->handlers:Lantlr/collections/impl/Vector;

    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 2367
    iget-object v1, p1, Lantlr/ExceptionSpec;->handlers:Lantlr/collections/impl/Vector;

    invoke-virtual {v1, v0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/ExceptionHandler;

    .line 2369
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "catch ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lantlr/ExceptionHandler;->exceptionTypeAndName:Lantlr/Token;

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2370
    const-string v2, "{"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2371
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2372
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v3, :cond_0

    .line 2373
    const-string v3, "if (0 == inputState.guessing)"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2374
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2375
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2379
    :cond_0
    new-instance v3, Lantlr/ActionTransInfo;

    invoke-direct {v3}, Lantlr/ActionTransInfo;-><init>()V

    .line 2380
    iget-object v4, v1, Lantlr/ExceptionHandler;->action:Lantlr/Token;

    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    iget-object v1, v1, Lantlr/ExceptionHandler;->action:Lantlr/Token;

    invoke-virtual {v1}, Lantlr/Token;->getLine()I

    move-result v1

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0, v4, v1, v5, v3}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->printAction(Ljava/lang/String;)V

    .line 2383
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v1, v1, Lantlr/Grammar;->hasSyntacticPredicate:Z

    const-string v3, "}"

    if-eqz v1, :cond_1

    .line 2385
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2386
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2387
    const-string v1, "else"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2388
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2389
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2392
    const-string v1, "throw;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2393
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2394
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2397
    :cond_1
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2398
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method private genErrorTryForElement(Lantlr/AlternativeElement;)V
    .locals 3

    .line 2403
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2404
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    .line 2405
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-eqz v1, :cond_0

    .line 2406
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    invoke-static {v0}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2408
    :cond_0
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1, v0}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v0

    check-cast v0, Lantlr/RuleSymbol;

    if-nez v0, :cond_1

    .line 2410
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v2, "Enclosing rule not found!"

    invoke-virtual {v1, v2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 2412
    :cond_1
    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lantlr/RuleBlock;->findExceptionSpec(Ljava/lang/String;)Lantlr/ExceptionSpec;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2414
    const-string p1, "try   // for error handling"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2415
    const-string p1, "{"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2416
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    :cond_2
    return-void
.end method

.method private genLiteralsTest()V
    .locals 1

    .line 2455
    const-string v0, "_ttype = testLiteralsTable(_ttype);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method private genLiteralsTestForPartialToken()V
    .locals 1

    .line 2459
    const-string v0, "_ttype = testLiteralsTable(text.ToString(_begin, text.Length-_begin), _ttype);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method private getValueString(I)Ljava/lang/String;
    .locals 3

    .line 3671
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_0

    .line 3672
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {p0, p1}, Lantlr/CharFormatter;->literalChar(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3676
    :cond_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v0, p1}, Lantlr/TokenManager;->getTokenSymbolAt(I)Lantlr/TokenSymbol;

    move-result-object v0

    if-nez v0, :cond_1

    .line 3678
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3681
    :cond_1
    invoke-virtual {v0}, Lantlr/TokenSymbol;->getId()Ljava/lang/String;

    move-result-object v1

    .line 3682
    instance-of v2, v0, Lantlr/StringLiteralSymbol;

    if-eqz v2, :cond_4

    .line 3686
    check-cast v0, Lantlr/StringLiteralSymbol;

    .line 3687
    invoke-virtual {v0}, Lantlr/StringLiteralSymbol;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 3692
    :cond_2
    invoke-direct {p0, v1}, Lantlr/CSharpCodeGenerator;->mangleLiteral(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    .line 3694
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :cond_3
    return-object p0

    :cond_4
    return-object v1
.end method

.method private lookaheadString(I)Ljava/lang/String;
    .locals 1

    .line 3721
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_0

    .line 3722
    const-string p0, "_t.Type"

    return-object p0

    .line 3724
    :cond_0
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p0, p0, Lantlr/LexerGrammar;

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    if-ne p1, p0, :cond_1

    .line 3726
    const-string p0, "cached_LA1"

    return-object p0

    :cond_1
    const/4 p0, 0x2

    if-ne p1, p0, :cond_2

    .line 3729
    const-string p0, "cached_LA2"

    return-object p0

    .line 3732
    :cond_2
    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "LA("

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mangleLiteral(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 3742
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v0, v0, Lantlr/Tool;->literalsPrefix:Ljava/lang/String;

    const/4 v1, 0x1

    move v2, v1

    .line 3743
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    if-ge v2, v3, :cond_1

    .line 3744
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLetter(C)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5f

    if-eq v3, v4, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 3748
    :cond_0
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3750
    :cond_1
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-boolean p0, p0, Lantlr/Tool;->upperCaseMangledLiterals:Z

    if-eqz p0, :cond_2

    .line 3751
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method private mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V
    .locals 2

    .line 3848
    instance-of v0, p1, Lantlr/TreeElement;

    if-eqz v0, :cond_0

    .line 3849
    check-cast p1, Lantlr/TreeElement;

    iget-object p1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-direct {p0, p1, p2}, Lantlr/CSharpCodeGenerator;->mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V

    return-void

    .line 3857
    :cond_0
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    .line 3858
    instance-of v0, p1, Lantlr/TokenRefElement;

    if-eqz v0, :cond_1

    .line 3860
    check-cast p1, Lantlr/TokenRefElement;

    iget-object p1, p1, Lantlr/TokenRefElement;->atomText:Ljava/lang/String;

    goto :goto_0

    .line 3862
    :cond_1
    instance-of v0, p1, Lantlr/RuleRefElement;

    if-eqz v0, :cond_2

    .line 3864
    check-cast p1, Lantlr/RuleRefElement;

    iget-object p1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_4

    .line 3869
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 3875
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    if-eqz v0, :cond_3

    .line 3871
    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3872
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    sget-object p2, Lantlr/CSharpCodeGenerator;->NONUNIQUE:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 3875
    :cond_3
    invoke-virtual {v1, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-void
.end method

.method private setupGrammarParameters(Lantlr/Grammar;)V
    .locals 8

    .line 3934
    instance-of v0, p1, Lantlr/ParserGrammar;

    if-nez v0, :cond_0

    instance-of v1, p1, Lantlr/LexerGrammar;

    if-nez v1, :cond_0

    instance-of v1, p1, Lantlr/TreeWalkerGrammar;

    if-eqz v1, :cond_2

    .line 3943
    :cond_0
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v1, v1, Lantlr/Tool;->nameSpace:Lantlr/NameSpace;

    if-eqz v1, :cond_1

    .line 3944
    new-instance v1, Lantlr/CSharpNameSpace;

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v2, v2, Lantlr/Tool;->nameSpace:Lantlr/NameSpace;

    invoke-virtual {v2}, Lantlr/NameSpace;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lantlr/CSharpNameSpace;-><init>(Ljava/lang/String;)V

    sput-object v1, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    .line 3949
    :cond_1
    const-string v1, "namespace"

    invoke-virtual {p1, v1}, Lantlr/Grammar;->hasOption(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 3950
    invoke-virtual {p1, v1}, Lantlr/Grammar;->getOption(Ljava/lang/String;)Lantlr/Token;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 3952
    new-instance v2, Lantlr/CSharpNameSpace;

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lantlr/CSharpNameSpace;-><init>(Ljava/lang/String;)V

    sput-object v2, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    :cond_2
    const/4 v1, 0x1

    .line 3966
    const-string v2, "null"

    const-string v3, "RecognitionException"

    const-string v4, "\""

    const-string v5, "AST"

    const-string v6, ""

    const-string v7, "ASTLabelType"

    if-eqz v0, :cond_4

    .line 3967
    iput-object v5, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 3968
    invoke-virtual {p1, v7}, Lantlr/Grammar;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3969
    invoke-virtual {p1, v7}, Lantlr/Grammar;->getOption(Ljava/lang/String;)Lantlr/Token;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 3971
    invoke-virtual {p1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v4, v4}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 3973
    iput-boolean v1, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    .line 3974
    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 3978
    :cond_3
    const-string p1, "IToken "

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 3979
    iput-object v2, p0, Lantlr/CSharpCodeGenerator;->labeledElementInit:Ljava/lang/String;

    .line 3980
    iput-object v6, p0, Lantlr/CSharpCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    .line 3981
    iput-object v6, p0, Lantlr/CSharpCodeGenerator;->commonExtraParams:Ljava/lang/String;

    .line 3982
    iput-object v6, p0, Lantlr/CSharpCodeGenerator;->commonLocalVars:Ljava/lang/String;

    .line 3983
    const-string p1, "LT(1)"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 3984
    iput-object v3, p0, Lantlr/CSharpCodeGenerator;->exceptionThrown:Ljava/lang/String;

    .line 3985
    const-string p1, "throw new NoViableAltException(LT(1), getFilename());"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->throwNoViable:Ljava/lang/String;

    return-void

    .line 3987
    :cond_4
    instance-of v0, p1, Lantlr/LexerGrammar;

    if-eqz v0, :cond_5

    .line 3988
    const-string p1, "char "

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 3989
    const-string p1, "\'\\0\'"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->labeledElementInit:Ljava/lang/String;

    .line 3990
    iput-object v6, p0, Lantlr/CSharpCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    .line 3991
    const-string p1, "bool _createToken"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->commonExtraParams:Ljava/lang/String;

    .line 3992
    const-string p1, "int _ttype; IToken _token=null; int _begin=text.Length;"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->commonLocalVars:Ljava/lang/String;

    .line 3993
    const-string p1, "cached_LA1"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 3994
    iput-object v3, p0, Lantlr/CSharpCodeGenerator;->exceptionThrown:Ljava/lang/String;

    .line 3995
    const-string p1, "throw new NoViableAltForCharException(cached_LA1, getFilename(), getLine(), getColumn());"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->throwNoViable:Ljava/lang/String;

    return-void

    .line 3997
    :cond_5
    instance-of v0, p1, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_9

    .line 3998
    iput-object v5, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 3999
    iput-object v5, p0, Lantlr/CSharpCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 4000
    invoke-virtual {p1, v7}, Lantlr/Grammar;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 4001
    invoke-virtual {p1, v7}, Lantlr/Grammar;->getOption(Ljava/lang/String;)Lantlr/Token;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 4003
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4, v4}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 4005
    iput-boolean v1, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    .line 4006
    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 4007
    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 4011
    :cond_6
    invoke-virtual {p1, v7}, Lantlr/Grammar;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 4012
    new-instance v0, Lantlr/Token;

    const/4 v1, 0x6

    invoke-direct {v0, v1, v5}, Lantlr/Token;-><init>(ILjava/lang/String;)V

    invoke-virtual {p1, v7, v0}, Lantlr/Grammar;->setOption(Ljava/lang/String;Lantlr/Token;)Z

    .line 4014
    :cond_7
    iput-object v2, p0, Lantlr/CSharpCodeGenerator;->labeledElementInit:Ljava/lang/String;

    .line 4015
    const-string p1, "_t"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    .line 4016
    const-string v0, "AST _t"

    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->commonExtraParams:Ljava/lang/String;

    .line 4017
    iput-object v6, p0, Lantlr/CSharpCodeGenerator;->commonLocalVars:Ljava/lang/String;

    .line 4018
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v0, :cond_8

    .line 4019
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "(_t==ASTNULL) ? null : ("

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ")_t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    goto :goto_0

    .line 4021
    :cond_8
    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 4022
    :goto_0
    iput-object v3, p0, Lantlr/CSharpCodeGenerator;->exceptionThrown:Ljava/lang/String;

    .line 4023
    const-string p1, "throw new NoViableAltException(_t);"

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->throwNoViable:Ljava/lang/String;

    return-void

    .line 4026
    :cond_9
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string p1, "Unknown grammar type"

    invoke-virtual {p0, p1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    return-void
.end method

.method private static suitableForCaseExpression(Lantlr/Alternative;)Z
    .locals 2

    .line 2164
    iget v0, p0, Lantlr/Alternative;->lookaheadDepth:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object p0, p0, v1

    iget-object p0, p0, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0}, Lantlr/collections/impl/BitSet;->degree()I

    move-result p0

    const/16 v0, 0x7f

    if-gt p0, v0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method protected addSemPred(Ljava/lang/String;)I
    .locals 1

    .line 138
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    invoke-virtual {v0, p1}, Lantlr/collections/impl/Vector;->appendElement(Ljava/lang/Object;)V

    .line 139
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    invoke-virtual {p0}, Lantlr/collections/impl/Vector;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public exitIfError()V
    .locals 1

    .line 144
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    invoke-virtual {v0}, Lantlr/Tool;->hasError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v0, "Exiting due to errors."

    invoke-virtual {p0, v0}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public gen()V
    .locals 3

    .line 155
    :try_start_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    iget-object v0, v0, Lantlr/DefineGrammarSymbols;->grammars:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 156
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 157
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/Grammar;

    .line 159
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-virtual {v1, v2}, Lantlr/Grammar;->setGrammarAnalyzer(Lantlr/LLkGrammarAnalyzer;)V

    .line 160
    invoke-virtual {v1, p0}, Lantlr/Grammar;->setCodeGenerator(Lantlr/CodeGenerator;)V

    .line 161
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v2, v1}, Lantlr/LLkGrammarAnalyzer;->setGrammar(Lantlr/Grammar;)V

    .line 163
    invoke-direct {p0, v1}, Lantlr/CSharpCodeGenerator;->setupGrammarParameters(Lantlr/Grammar;)V

    .line 164
    invoke-virtual {v1}, Lantlr/Grammar;->generate()V

    .line 165
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->exitIfError()V

    goto :goto_0

    .line 169
    :cond_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    iget-object v0, v0, Lantlr/DefineGrammarSymbols;->tokenManagers:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 170
    :goto_1
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 171
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/TokenManager;

    .line 172
    invoke-interface {v1}, Lantlr/TokenManager;->isReadOnly()Z

    move-result v2

    if-nez v2, :cond_1

    .line 176
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->genTokenTypes(Lantlr/TokenManager;)V

    .line 178
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->genTokenInterchange(Lantlr/TokenManager;)V

    .line 180
    :cond_1
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->exitIfError()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_2
    return-void

    :catch_0
    move-exception v0

    .line 184
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lantlr/Tool;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/ActionElement;)V
    .locals 4

    .line 192
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "genAction("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 193
    :cond_0
    iget-boolean v0, p1, Lantlr/ActionElement;->isSemPred:Z

    if-eqz v0, :cond_1

    .line 194
    iget-object v0, p1, Lantlr/ActionElement;->actionText:Ljava/lang/String;

    iget p1, p1, Lantlr/ActionElement;->line:I

    invoke-virtual {p0, v0, p1}, Lantlr/CSharpCodeGenerator;->genSemPred(Ljava/lang/String;I)V

    return-void

    .line 197
    :cond_1
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v0, :cond_2

    .line 198
    const-string v0, "if (0==inputState.guessing)"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 199
    const-string v0, "{"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 200
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 203
    :cond_2
    new-instance v0, Lantlr/ActionTransInfo;

    invoke-direct {v0}, Lantlr/ActionTransInfo;-><init>()V

    .line 204
    iget-object v1, p1, Lantlr/ActionElement;->actionText:Ljava/lang/String;

    invoke-virtual {p1}, Lantlr/ActionElement;->getLine()I

    move-result p1

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0, v1, p1, v2, v0}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object p1

    .line 208
    iget-object v1, v0, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 213
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, v0, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, " = ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")currentAST.root;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 217
    :cond_3
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->printAction(Ljava/lang/String;)V

    .line 219
    iget-boolean p1, v0, Lantlr/ActionTransInfo;->assignToRoot:Z

    if-eqz p1, :cond_4

    .line 221
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v1, "currentAST.root = "

    invoke-direct {p1, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, v0, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 223
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v2, "if ( (null != "

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v2, ") && (null != "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object v2, v0, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v2, ".getFirstChild()) )"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 224
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 225
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v2, "currentAST.child = "

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v3, ".getFirstChild();"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 226
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 227
    const-string p1, "else"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 228
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 229
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 230
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 231
    const-string p1, "currentAST.advanceChildToEnd();"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 234
    :cond_4
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p1, p1, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz p1, :cond_5

    .line 235
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 236
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public gen(Lantlr/AlternativeBlock;)V
    .locals 3

    .line 245
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "gen("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 246
    :cond_0
    const-string v0, "{"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 247
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 249
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 250
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 253
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 254
    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 255
    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 258
    :cond_1
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v2, p1}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/AlternativeBlock;)Z

    .line 260
    invoke-virtual {p0, p1, v1}, Lantlr/CSharpCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/CSharpBlockFinishingInfo;

    move-result-object p1

    .line 261
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-direct {p0, p1, v2}, Lantlr/CSharpCodeGenerator;->genBlockFinish(Lantlr/CSharpBlockFinishingInfo;Ljava/lang/String;)V

    .line 263
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 264
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 267
    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    return-void
.end method

.method public gen(Lantlr/BlockEndElement;)V
    .locals 2

    .line 275
    iget-boolean p0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz p0, :cond_0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "genRuleEnd("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public gen(Lantlr/CharLiteralElement;)V
    .locals 3

    .line 281
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "genChar("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 283
    :cond_0
    invoke-virtual {p1}, Lantlr/CharLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 284
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/CharLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 287
    :cond_1
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v0, :cond_2

    .line 288
    invoke-virtual {p1}, Lantlr/CharLiteralElement;->getAutoGenType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    :cond_2
    const/4 v2, 0x0

    :cond_3
    iput-boolean v2, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 289
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 290
    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    return-void
.end method

.method public gen(Lantlr/CharRangeElement;)V
    .locals 3

    .line 296
    invoke-virtual {p1}, Lantlr/CharRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_0

    .line 297
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/CharRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 299
    :cond_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lantlr/CharRangeElement;->getAutoGenType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 302
    const-string v1, "_saveIndex = text.Length;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 304
    :cond_3
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "matchRange("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lantlr/CharRangeElement;->beginText:Ljava/lang/String;

    invoke-static {v2}, Lantlr/CSharpCodeGenerator;->OctalToUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object p1, p1, Lantlr/CharRangeElement;->endText:Ljava/lang/String;

    invoke-static {p1}, Lantlr/CSharpCodeGenerator;->OctalToUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, ");"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    if-eqz v0, :cond_4

    .line 307
    const-string p1, "text.Length = _saveIndex;"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public gen(Lantlr/LexerGrammar;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 312
    iget-boolean v0, p1, Lantlr/LexerGrammar;->debuggingOutput:Z

    if-eqz v0, :cond_0

    .line 313
    new-instance v0, Lantlr/collections/impl/Vector;

    invoke-direct {v0}, Lantlr/collections/impl/Vector;-><init>()V

    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    .line 315
    :cond_0
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 316
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-nez v0, :cond_1

    .line 317
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "Internal error generating lexer"

    invoke-virtual {v0, v1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 319
    :cond_1
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBody(Lantlr/LexerGrammar;)V

    return-void
.end method

.method public gen(Lantlr/OneOrMoreBlock;)V
    .locals 9

    .line 325
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "gen+("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 328
    :cond_0
    const-string v0, "{ // ( ... )+"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 329
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 330
    iget v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/2addr v0, v1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 331
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 332
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 333
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "_cnt_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 336
    :cond_1
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "_cnt"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lantlr/OneOrMoreBlock;->ID:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 338
    :goto_0
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "int "

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "=0;"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 339
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 340
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 343
    :cond_2
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "_loop"

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/OneOrMoreBlock;->ID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 346
    :goto_1
    const-string v3, "for (;;)"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 347
    const-string v3, "{"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 348
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v3, v1

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 349
    iget v3, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/2addr v3, v1

    iput v3, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 352
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 355
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 356
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 357
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 360
    :cond_3
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v4, p1}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/OneOrMoreBlock;)Z

    .line 373
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v4, v4, Lantlr/Grammar;->maxk:I

    .line 375
    iget-boolean v5, p1, Lantlr/OneOrMoreBlock;->greedy:Z

    const/4 v6, 0x0

    if-nez v5, :cond_4

    iget v5, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    if-gt v5, v7, :cond_4

    iget-object v5, p1, Lantlr/OneOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    iget v7, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    aget-object v5, v5, v7

    invoke-virtual {v5}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 380
    iget v4, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    goto :goto_2

    .line 382
    :cond_4
    iget-boolean v5, p1, Lantlr/OneOrMoreBlock;->greedy:Z

    if-nez v5, :cond_5

    iget v5, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    const v7, 0x7fffffff

    if-ne v5, v7, :cond_5

    :goto_2
    move v5, v1

    goto :goto_3

    :cond_5
    move v5, v6

    :goto_3
    if-eqz v5, :cond_7

    .line 391
    iget-boolean v5, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v5, :cond_6

    .line 392
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuffer;

    const-string v8, "nongreedy (...)+ loop; exit depth is "

    invoke-direct {v7, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v8, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 395
    :cond_6
    iget-object v5, p1, Lantlr/OneOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    invoke-virtual {p0, v5, v4}, Lantlr/CSharpCodeGenerator;->getLookaheadTestExpression([Lantlr/Lookahead;I)Ljava/lang/String;

    move-result-object v4

    .line 398
    const-string v5, "// nongreedy exit test"

    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 399
    new-instance v5, Ljava/lang/StringBuffer;

    const-string v7, "if (("

    invoke-direct {v5, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v7, " >= 1) && "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, ") goto "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "_breakloop;"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 402
    :cond_7
    invoke-virtual {p0, p1, v6}, Lantlr/CSharpCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/CSharpBlockFinishingInfo;

    move-result-object p1

    .line 403
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "if ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " >= 1) { goto "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "_breakloop; } else { "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "; }"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1, v4}, Lantlr/CSharpCodeGenerator;->genBlockFinish(Lantlr/CSharpBlockFinishingInfo;Ljava/lang/String;)V

    .line 408
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "++;"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 409
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 410
    iget p1, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v0, p1, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v0, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-ne p1, v0, :cond_8

    .line 411
    iput v6, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 412
    :cond_8
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 413
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "_breakloop:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 414
    const-string p1, ";"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 415
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 416
    iget p1, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v0, p1, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v0, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-ne p1, v0, :cond_9

    .line 417
    iput v6, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 418
    :cond_9
    const-string p1, "}    // ( ... )+"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 421
    iput-object v3, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    return-void
.end method

.method public gen(Lantlr/ParserGrammar;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    iget-boolean v0, p1, Lantlr/ParserGrammar;->debuggingOutput:Z

    if-eqz v0, :cond_0

    .line 429
    new-instance v0, Lantlr/collections/impl/Vector;

    invoke-direct {v0}, Lantlr/collections/impl/Vector;-><init>()V

    iput-object v0, p0, Lantlr/CSharpCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    .line 431
    :cond_0
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 432
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/ParserGrammar;

    if-nez v0, :cond_1

    .line 433
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "Internal error generating parser"

    invoke-virtual {v0, v1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 435
    :cond_1
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBody(Lantlr/ParserGrammar;)V

    return-void
.end method

.method public gen(Lantlr/RuleRefElement;)V
    .locals 6

    .line 442
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "genRR("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 443
    :cond_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v0

    check-cast v0, Lantlr/RuleSymbol;

    .line 444
    const-string v1, "Rule \'"

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 450
    instance-of v2, v0, Lantlr/RuleSymbol;

    if-nez v2, :cond_1

    .line 453
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\' does not name a grammar rule"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {p0}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v0, v1, p0, v2, p1}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    return-void

    .line 457
    :cond_1
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorTryForElement(Lantlr/AlternativeElement;)V

    .line 461
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    iget v2, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v2, :cond_2

    .line 465
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, " = _t==ASTNULL ? null : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 469
    :cond_2
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    const/4 v3, 0x3

    if-eqz v2, :cond_4

    iget-boolean v2, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    move-result v2

    if-ne v2, v3, :cond_4

    .line 471
    :cond_3
    invoke-direct {p0}, Lantlr/CSharpCodeGenerator;->declareSaveIndexVariableIfNeeded()V

    .line 472
    const-string v2, "_saveIndex = text.Length;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 476
    :cond_4
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->printTabs()V

    .line 477
    iget-object v2, p1, Lantlr/RuleRefElement;->idAssign:Ljava/lang/String;

    if-eqz v2, :cond_6

    .line 480
    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 482
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\' has no return type"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result v5

    invoke-virtual {v0, v1, v2, v4, v5}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 484
    :cond_5
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p1, Lantlr/RuleRefElement;->idAssign:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_0

    .line 487
    :cond_6
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    if-nez v2, :cond_7

    iget v2, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v2, :cond_7

    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 489
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\' returns a value"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result v5

    invoke-virtual {v0, v1, v2, v4, v5}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 494
    :cond_7
    :goto_0
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->GenRuleInvocation(Lantlr/RuleRefElement;)V

    .line 497
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    move-result v0

    if-ne v0, v3, :cond_9

    .line 498
    :cond_8
    invoke-direct {p0}, Lantlr/CSharpCodeGenerator;->declareSaveIndexVariableIfNeeded()V

    .line 499
    const-string v0, "text.Length = _saveIndex;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 503
    :cond_9
    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_13

    .line 505
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->hasSyntacticPredicate:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    :cond_a
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    move-result v0

    if-ne v0, v1, :cond_c

    :cond_b
    move v0, v1

    goto :goto_1

    :cond_c
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_d

    .line 513
    const-string v2, "if (0 == inputState.guessing)"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 514
    const-string v2, "{"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 515
    iget v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v2, v1

    iput v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 518
    :cond_d
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->buildAST:Z

    if-eqz v2, :cond_e

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 521
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "_AST = ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ")returnAST;"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 523
    :cond_e
    iget-boolean v2, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    if-eqz v2, :cond_11

    .line 525
    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    move-result v2

    if-eq v2, v1, :cond_f

    const/4 v3, 0x2

    if-ne v2, v3, :cond_11

    .line 534
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v3, "Internal: encountered ^ after rule reference"

    invoke-virtual {v2, v3}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_2

    .line 528
    :cond_f
    iget-boolean v2, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v2, :cond_10

    .line 529
    const-string v2, "astFactory.addASTChild(ref currentAST, (AST)returnAST);"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 531
    :cond_10
    const-string v2, "astFactory.addASTChild(ref currentAST, returnAST);"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 542
    :cond_11
    :goto_2
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    if-eqz v2, :cond_12

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_12

    .line 544
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, " = returnToken_;"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_12
    if-eqz v0, :cond_13

    .line 549
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 550
    const-string v0, "}"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 553
    :cond_13
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorCatchForElement(Lantlr/AlternativeElement;)V

    return-void

    .line 447
    :cond_14
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\' is not defined"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {p0}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v0, v1, p0, v2, p1}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public gen(Lantlr/StringLiteralElement;)V
    .locals 3

    .line 559
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "genString("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 562
    :cond_0
    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_1

    .line 563
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 567
    :cond_1
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 570
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v0, :cond_2

    .line 571
    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getAutoGenType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    :cond_2
    const/4 v2, 0x0

    :cond_3
    iput-boolean v2, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 574
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 576
    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 579
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p1, p1, Lantlr/TreeWalkerGrammar;

    if-eqz p1, :cond_4

    .line 580
    const-string p1, "_t = _t.getNextSibling();"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public gen(Lantlr/TokenRangeElement;)V
    .locals 2

    .line 588
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorTryForElement(Lantlr/AlternativeElement;)V

    .line 589
    invoke-virtual {p1}, Lantlr/TokenRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_0

    .line 590
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/TokenRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 594
    :cond_0
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 597
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "matchRange("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/TokenRangeElement;->beginText:Ljava/lang/String;

    invoke-static {v1}, Lantlr/CSharpCodeGenerator;->OctalToUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p1, Lantlr/TokenRangeElement;->endText:Ljava/lang/String;

    invoke-static {v1}, Lantlr/CSharpCodeGenerator;->OctalToUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 598
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorCatchForElement(Lantlr/AlternativeElement;)V

    return-void
.end method

.method public gen(Lantlr/TokenRefElement;)V
    .locals 3

    .line 605
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "genTokenRef("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 606
    :cond_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_1

    .line 607
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "Token reference found in lexer"

    invoke-virtual {v0, v1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 609
    :cond_1
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorTryForElement(Lantlr/AlternativeElement;)V

    .line 611
    invoke-virtual {p1}, Lantlr/TokenRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_2

    .line 612
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/TokenRefElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 616
    :cond_2
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 618
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 619
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorCatchForElement(Lantlr/AlternativeElement;)V

    .line 622
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p1, p1, Lantlr/TreeWalkerGrammar;

    if-eqz p1, :cond_3

    .line 623
    const-string p1, "_t = _t.getNextSibling();"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public gen(Lantlr/TreeElement;)V
    .locals 6

    .line 629
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "AST __t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = _t;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 632
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v0}, Lantlr/GrammarAtom;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 633
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v1}, Lantlr/GrammarAtom;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = (ASTNULL == _t) ? null : ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ")_t;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 637
    :cond_0
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v0}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 638
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lantlr/TreeElement;->getLine()I

    move-result v3

    invoke-virtual {p1}, Lantlr/TreeElement;->getColumn()I

    move-result v4

    const-string v5, "Suffixing a root node with \'!\' is not implemented"

    invoke-virtual {v0, v5, v1, v3, v4}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    .line 640
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v0, v2}, Lantlr/GrammarAtom;->setAutoGenType(I)V

    .line 642
    :cond_1
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v0}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 643
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lantlr/TreeElement;->getLine()I

    move-result v3

    invoke-virtual {p1}, Lantlr/TreeElement;->getColumn()I

    move-result v4

    const-string v5, "Suffixing a root node with \'^\' is redundant; already a root"

    invoke-virtual {v0, v5, v1, v3, v4}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 645
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v0, v2}, Lantlr/GrammarAtom;->setAutoGenType(I)V

    .line 649
    :cond_2
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-direct {p0, v0}, Lantlr/CSharpCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 650
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_3

    .line 652
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "ASTPair __currentAST"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = currentAST.copy();"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 654
    const-string v0, "currentAST.root = currentAST.child;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 655
    const-string v0, "currentAST.child = null;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 659
    :cond_3
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    instance-of v0, v0, Lantlr/WildcardElement;

    if-eqz v0, :cond_4

    .line 660
    const-string v0, "if (null == _t) throw new MismatchedTokenException();"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 663
    :cond_4
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 666
    :goto_0
    const-string v0, "_t = _t.getFirstChild();"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 669
    :goto_1
    invoke-virtual {p1}, Lantlr/TreeElement;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v1

    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 670
    invoke-virtual {p1, v0}, Lantlr/TreeElement;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v1

    .line 671
    iget-object v1, v1, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    :goto_2
    if-eqz v1, :cond_5

    .line 673
    invoke-virtual {v1}, Lantlr/AlternativeElement;->generate()V

    .line 674
    iget-object v1, v1, Lantlr/AlternativeElement;->next:Lantlr/AlternativeElement;

    goto :goto_2

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 678
    :cond_6
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    const-string v1, ";"

    if-eqz v0, :cond_7

    .line 681
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "currentAST = __currentAST"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 684
    :cond_7
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "_t = __t"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 686
    const-string p1, "_t = _t.getNextSibling();"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/TreeWalkerGrammar;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 691
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 692
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-nez v0, :cond_0

    .line 693
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "Internal error generating tree-walker"

    invoke-virtual {v0, v1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 695
    :cond_0
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBody(Lantlr/TreeWalkerGrammar;)V

    return-void
.end method

.method public gen(Lantlr/WildcardElement;)V
    .locals 2

    .line 703
    invoke-virtual {p1}, Lantlr/WildcardElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_0

    .line 704
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/WildcardElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 708
    :cond_0
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 710
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_1

    .line 711
    const-string p1, "if (null == _t) throw new MismatchedTokenException();"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 713
    :cond_1
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_5

    .line 714
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    const/4 v1, 0x3

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lantlr/WildcardElement;->getAutoGenType()I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 716
    :cond_2
    invoke-direct {p0}, Lantlr/CSharpCodeGenerator;->declareSaveIndexVariableIfNeeded()V

    .line 717
    const-string v0, "_saveIndex = text.Length;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 719
    :cond_3
    const-string v0, "matchNot(EOF/*_CHAR*/);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 720
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lantlr/WildcardElement;->getAutoGenType()I

    move-result p1

    if-ne p1, v1, :cond_6

    .line 722
    :cond_4
    invoke-direct {p0}, Lantlr/CSharpCodeGenerator;->declareSaveIndexVariableIfNeeded()V

    .line 723
    const-string p1, "text.Length = _saveIndex;"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 727
    :cond_5
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "matchNot("

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lantlr/CSharpCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 731
    :cond_6
    :goto_0
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p1, p1, Lantlr/TreeWalkerGrammar;

    if-eqz p1, :cond_7

    .line 732
    const-string p1, "_t = _t.getNextSibling();"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public gen(Lantlr/ZeroOrMoreBlock;)V
    .locals 9

    .line 740
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "gen*("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 741
    :cond_0
    const-string v0, "{    // ( ... )*"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 742
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 743
    iget v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/2addr v0, v1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 744
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 746
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 747
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 750
    :cond_1
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "_loop"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lantlr/ZeroOrMoreBlock;->ID:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 752
    :goto_0
    const-string v2, "for (;;)"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 753
    const-string v2, "{"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 754
    iget v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v2, v1

    iput v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 755
    iget v2, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/2addr v2, v1

    iput v2, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 758
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 761
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 762
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 763
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 766
    :cond_2
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v3, p1}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/ZeroOrMoreBlock;)Z

    .line 779
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v3, v3, Lantlr/Grammar;->maxk:I

    .line 781
    iget-boolean v4, p1, Lantlr/ZeroOrMoreBlock;->greedy:Z

    const/4 v5, 0x0

    if-nez v4, :cond_3

    iget v4, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v6, v6, Lantlr/Grammar;->maxk:I

    if-gt v4, v6, :cond_3

    iget-object v4, p1, Lantlr/ZeroOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    iget v6, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    aget-object v4, v4, v6

    invoke-virtual {v4}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 786
    iget v3, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    goto :goto_1

    .line 788
    :cond_3
    iget-boolean v4, p1, Lantlr/ZeroOrMoreBlock;->greedy:Z

    if-nez v4, :cond_4

    iget v4, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    const v6, 0x7fffffff

    if-ne v4, v6, :cond_4

    :goto_1
    move v4, v1

    goto :goto_2

    :cond_4
    move v4, v5

    .line 793
    :goto_2
    const-string v6, "_breakloop;"

    if-eqz v4, :cond_6

    .line 794
    iget-boolean v4, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v4, :cond_5

    .line 795
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuffer;

    const-string v8, "nongreedy (...)* loop; exit depth is "

    invoke-direct {v7, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v8, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 798
    :cond_5
    iget-object v4, p1, Lantlr/ZeroOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    invoke-virtual {p0, v4, v3}, Lantlr/CSharpCodeGenerator;->getLookaheadTestExpression([Lantlr/Lookahead;I)Ljava/lang/String;

    move-result-object v3

    .line 801
    const-string v4, "// nongreedy exit test"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 802
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v7, "if ("

    invoke-direct {v4, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v4, ") goto "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 805
    :cond_6
    invoke-virtual {p0, p1, v5}, Lantlr/CSharpCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/CSharpBlockFinishingInfo;

    move-result-object p1

    .line 806
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, "goto "

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v3}, Lantlr/CSharpCodeGenerator;->genBlockFinish(Lantlr/CSharpBlockFinishingInfo;Ljava/lang/String;)V

    .line 808
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 809
    iget p1, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v3, p1, -0x1

    iput v3, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v3, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-ne p1, v3, :cond_7

    .line 810
    iput v5, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 811
    :cond_7
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 812
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "_breakloop:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 813
    const-string p1, ";"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 814
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 815
    iget p1, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v0, p1, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v0, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-ne p1, v0, :cond_8

    .line 816
    iput v5, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 817
    :cond_8
    const-string p1, "}    // ( ... )*"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 820
    iput-object v2, p0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    return-void
.end method

.method protected genASTDeclaration(Lantlr/AlternativeElement;)V
    .locals 1

    .line 2422
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;)V

    return-void
.end method

.method protected genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;)V
    .locals 1

    .line 2427
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2433
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2439
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string p3, "_AST = null;"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2442
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    invoke-virtual {p0, p1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V
    .locals 8

    .line 830
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 831
    invoke-virtual {p1}, Lantlr/Alternative;->getAutoGen()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    iput-boolean v3, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    .line 833
    iget-boolean v3, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v3, :cond_1

    .line 834
    invoke-virtual {p1}, Lantlr/Alternative;->getAutoGen()Z

    move-result v4

    if-eqz v4, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 837
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    .line 838
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    .line 841
    iget-object v4, p1, Lantlr/Alternative;->exceptionSpec:Lantlr/ExceptionSpec;

    if-eqz v4, :cond_2

    .line 842
    const-string v4, "try        // for error handling"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 843
    const-string v4, "{"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 844
    iget v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v4, v2

    iput v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 847
    :cond_2
    iget-object v4, p1, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    .line 848
    :goto_1
    instance-of v5, v4, Lantlr/BlockEndElement;

    if-nez v5, :cond_3

    .line 849
    invoke-virtual {v4}, Lantlr/AlternativeElement;->generate()V

    .line 850
    iget-object v4, v4, Lantlr/AlternativeElement;->next:Lantlr/AlternativeElement;

    goto :goto_1

    .line 853
    :cond_3
    iget-boolean v4, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    if-eqz v4, :cond_6

    .line 855
    instance-of v4, p2, Lantlr/RuleBlock;

    if-eqz v4, :cond_5

    .line 858
    check-cast p2, Lantlr/RuleBlock;

    .line 859
    iget-boolean v4, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v4, :cond_4

    .line 861
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p2}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v4, "_AST = ("

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v4, ")currentAST.root;"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 865
    :cond_4
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p2}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v4, "_AST = currentAST.root;"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 868
    :cond_5
    invoke-virtual {p2}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 871
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v5}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lantlr/AlternativeBlock;->getLine()I

    move-result v6

    invoke-virtual {p2}, Lantlr/AlternativeBlock;->getColumn()I

    move-result p2

    const-string v7, "Labeled subrules not yet supported"

    invoke-virtual {v4, v7, v5, v6, p2}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 875
    :cond_6
    :goto_2
    iget-object p2, p1, Lantlr/Alternative;->exceptionSpec:Lantlr/ExceptionSpec;

    if-eqz p2, :cond_7

    .line 878
    iget p2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p2, v2

    iput p2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 879
    const-string p2, "}"

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 880
    iget-object p1, p1, Lantlr/Alternative;->exceptionSpec:Lantlr/ExceptionSpec;

    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->genErrorHandler(Lantlr/ExceptionSpec;)V

    .line 883
    :cond_7
    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    .line 884
    iput-boolean v3, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 886
    iput-object v1, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    return-void
.end method

.method protected genBitsets(Lantlr/collections/impl/Vector;I)V
    .locals 2

    .line 900
    const-string v0, ""

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 901
    :goto_0
    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 903
    invoke-virtual {p1, v0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/collections/impl/BitSet;

    .line 905
    invoke-virtual {v1, p2}, Lantlr/collections/impl/BitSet;->growToInclude(I)V

    .line 906
    invoke-direct {p0, v1, v0}, Lantlr/CSharpCodeGenerator;->genBitSet(Lantlr/collections/impl/BitSet;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected genBlockInitAction(Lantlr/AlternativeBlock;)V
    .locals 3

    .line 1025
    iget-object v0, p1, Lantlr/AlternativeBlock;->initAction:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1026
    iget-object v0, p1, Lantlr/AlternativeBlock;->initAction:Ljava/lang/String;

    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLine()I

    move-result p1

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, p1, v1, v2}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->printAction(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected genBlockPreamble(Lantlr/AlternativeBlock;)V
    .locals 8

    .line 1037
    instance-of v0, p1, Lantlr/RuleBlock;

    if-eqz v0, :cond_6

    .line 1038
    check-cast p1, Lantlr/RuleBlock;

    .line 1039
    iget-object v0, p1, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    .line 1040
    :goto_0
    iget-object v1, p1, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 1042
    iget-object v1, p1, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v1, v0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/AlternativeElement;

    .line 1049
    instance-of v2, v1, Lantlr/RuleRefElement;

    const-string v3, ";"

    const-string v4, " = "

    const-string v5, " "

    if-nez v2, :cond_2

    instance-of v2, v1, Lantlr/AlternativeBlock;

    if-eqz v2, :cond_0

    instance-of v2, v1, Lantlr/RuleBlock;

    if-nez v2, :cond_0

    instance-of v2, v1, Lantlr/SynPredBlock;

    if-nez v2, :cond_0

    .line 1056
    move-object v2, v1

    check-cast v2, Lantlr/AlternativeBlock;

    iget-boolean v6, v2, Lantlr/AlternativeBlock;->not:Z

    if-eqz v6, :cond_2

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v7, v7, Lantlr/LexerGrammar;

    invoke-interface {v6, v2, v7}, Lantlr/LLkGrammarAnalyzer;->subruleCanBeInverted(Lantlr/AlternativeBlock;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1064
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->labeledElementType:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->labeledElementInit:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1065
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->buildAST:Z

    if-eqz v2, :cond_5

    .line 1066
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;)V

    goto/16 :goto_1

    .line 1089
    :cond_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->labeledElementType:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->labeledElementInit:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1091
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->buildAST:Z

    if-eqz v2, :cond_5

    .line 1093
    instance-of v2, v1, Lantlr/GrammarAtom;

    if-eqz v2, :cond_1

    move-object v2, v1

    check-cast v2, Lantlr/GrammarAtom;

    invoke-virtual {v2}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1096
    invoke-virtual {v2}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;)V

    goto :goto_1

    .line 1099
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;)V

    goto :goto_1

    .line 1070
    :cond_2
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->buildAST:Z

    if-eqz v2, :cond_3

    .line 1074
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;)V

    .line 1076
    :cond_3
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    if-eqz v2, :cond_4

    .line 1077
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v6, "IToken "

    invoke-direct {v2, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v6, " = null;"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1079
    :cond_4
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_5

    .line 1082
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->labeledElementType:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->labeledElementInit:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_5
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public genBody(Lantlr/LexerGrammar;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1112
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v0}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->setupOutput(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1114
    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    const/4 v1, 0x1

    .line 1115
    iput-boolean v1, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 1117
    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1120
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genHeader()V

    .line 1122
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    const-string v3, ""

    invoke-virtual {v2, v3}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1125
    sget-object v2, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz v2, :cond_0

    .line 1126
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {v2, v4}, Lantlr/CSharpNameSpace;->emitDeclarations(Ljava/io/PrintWriter;)V

    .line 1127
    :cond_0
    iget v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v2, v1

    iput v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1130
    const-string v2, "// Generate header specific to lexer CSharp file"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1131
    const-string v2, "using System;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1132
    const-string v2, "using Stream                          = System.IO.Stream;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1133
    const-string v2, "using TextReader                      = System.IO.TextReader;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1134
    const-string v2, "using Hashtable                       = System.Collections.Hashtable;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1135
    const-string v2, "using Comparer                        = System.Collections.Comparer;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1136
    iget-boolean v2, p1, Lantlr/LexerGrammar;->caseSensitiveLiterals:Z

    if-nez v2, :cond_1

    .line 1138
    const-string v2, "using CaseInsensitiveHashCodeProvider = System.Collections.CaseInsensitiveHashCodeProvider;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1139
    const-string v2, "using CaseInsensitiveComparer         = System.Collections.CaseInsensitiveComparer;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1141
    :cond_1
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1142
    const-string v2, "using TokenStreamException            = antlr.TokenStreamException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1143
    const-string v2, "using TokenStreamIOException          = antlr.TokenStreamIOException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1144
    const-string v2, "using TokenStreamRecognitionException = antlr.TokenStreamRecognitionException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1145
    const-string v2, "using CharStreamException             = antlr.CharStreamException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1146
    const-string v2, "using CharStreamIOException           = antlr.CharStreamIOException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1147
    const-string v2, "using ANTLRException                  = antlr.ANTLRException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1148
    const-string v2, "using CharScanner                     = antlr.CharScanner;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1149
    const-string v2, "using InputBuffer                     = antlr.InputBuffer;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1150
    const-string v2, "using ByteBuffer                      = antlr.ByteBuffer;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1151
    const-string v2, "using CharBuffer                      = antlr.CharBuffer;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1152
    const-string v2, "using Token                           = antlr.Token;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1153
    const-string v2, "using IToken                          = antlr.IToken;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1154
    const-string v2, "using CommonToken                     = antlr.CommonToken;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1155
    const-string v2, "using SemanticException               = antlr.SemanticException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1156
    const-string v2, "using RecognitionException            = antlr.RecognitionException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1157
    const-string v2, "using NoViableAltForCharException     = antlr.NoViableAltForCharException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1158
    const-string v2, "using MismatchedCharException         = antlr.MismatchedCharException;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1159
    const-string v2, "using TokenStream                     = antlr.TokenStream;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1160
    const-string v2, "using LexerSharedInputState           = antlr.LexerSharedInputState;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1161
    const-string v2, "using BitSet                          = antlr.collections.impl.BitSet;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1164
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->preambleAction:Lantlr/Token;

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1168
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->superClass:Ljava/lang/String;

    .line 1172
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    if-eqz v2, :cond_2

    .line 1169
    iget-object v2, v4, Lantlr/Grammar;->superClass:Ljava/lang/String;

    goto :goto_0

    .line 1172
    :cond_2
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v5, "antlr."

    invoke-direct {v2, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1176
    :goto_0
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v4, :cond_3

    .line 1178
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 1181
    :cond_3
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v5, "classHeaderPrefix"

    invoke-virtual {v4, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lantlr/Token;

    .line 1182
    const-string v5, "\""

    const-string v6, "public "

    if-nez v4, :cond_4

    .line 1183
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 1186
    :cond_4
    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_5

    .line 1188
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 1191
    :cond_5
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v7, " "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1195
    :goto_1
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v7, "class "

    invoke-direct {v4, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v7}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v7, " : "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1196
    const-string v2, ", TokenStream"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1197
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v4, "classHeaderSuffix"

    invoke-virtual {v2, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lantlr/Token;

    .line 1198
    const-string v4, ", "

    if-eqz v2, :cond_6

    .line 1200
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 1203
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1206
    :cond_6
    const-string v2, " {"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1207
    iget v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v2, v1

    iput v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1210
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->genTokenDefinitions(Lantlr/TokenManager;)V

    .line 1213
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v5}, Lantlr/Token;->getLine()I

    move-result v5

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v8, 0x0

    invoke-virtual {p0, v2, v5, v7, v8}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1221
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v5}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v5, "(Stream ins) : this(new ByteBuffer(ins))"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1222
    const-string v2, "{"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1223
    const-string v5, "}"

    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1224
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1230
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v9, "(TextReader r) : this(new CharBuffer(r))"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1231
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1232
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1233
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1235
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v9, "(InputBuffer ib)"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1237
    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v7, :cond_7

    .line 1238
    const-string v7, " : this(new LexerSharedInputState(new antlr.debug.DebuggingInputBuffer(ib)))"

    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 1240
    :cond_7
    const-string v7, " : this(new LexerSharedInputState(ib))"

    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1241
    :goto_2
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1242
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1243
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1248
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v6}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, "(LexerSharedInputState state) : base(state)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1249
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1250
    iget v6, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v6, v1

    iput v6, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1251
    const-string v6, "initialize();"

    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1252
    iget v6, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v6, v1

    iput v6, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1253
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1256
    const-string v6, "private void initialize()"

    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1257
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1258
    iget v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v2, v1

    iput v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1262
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v2, :cond_8

    .line 1263
    const-string v2, "ruleNames  = _ruleNames;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1264
    const-string v2, "semPredNames = _semPredNames;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1265
    const-string v2, "setupDebugging();"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1271
    :cond_8
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v6, "caseSensitiveLiterals = "

    invoke-direct {v2, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-boolean v6, p1, Lantlr/LexerGrammar;->caseSensitiveLiterals:Z

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v6, ";"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1272
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v6, "setCaseSensitive("

    invoke-direct {v2, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-boolean v6, p1, Lantlr/LexerGrammar;->caseSensitive:Z

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v6, ");"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1277
    iget-boolean p1, p1, Lantlr/LexerGrammar;->caseSensitiveLiterals:Z

    if-eqz p1, :cond_9

    .line 1278
    const-string p1, "literals = new Hashtable(100, (float) 0.4, null, Comparer.Default);"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_3

    .line 1280
    :cond_9
    const-string p1, "literals = new Hashtable(100, (float) 0.4, CaseInsensitiveHashCodeProvider.Default, CaseInsensitiveComparer.Default);"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1281
    :goto_3
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object p1, p1, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {p1}, Lantlr/TokenManager;->getTokenSymbolKeys()Ljava/util/Enumeration;

    move-result-object p1

    .line 1282
    :cond_a
    :goto_4
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 1283
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1284
    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v9, 0x22

    if-ne v7, v9, :cond_a

    .line 1287
    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v7, v2}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v2

    .line 1288
    instance-of v7, v2, Lantlr/StringLiteralSymbol;

    if-eqz v7, :cond_a

    .line 1289
    check-cast v2, Lantlr/StringLiteralSymbol;

    .line 1290
    new-instance v7, Ljava/lang/StringBuffer;

    const-string v9, "literals.Add("

    invoke-direct {v7, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lantlr/StringLiteralSymbol;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v2}, Lantlr/StringLiteralSymbol;->getTokenType()I

    move-result v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_4

    .line 1295
    :cond_b
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1296
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1299
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p1, p1, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz p1, :cond_e

    .line 1300
    const-string p1, "private static readonly string[] _ruleNames = new string[] {"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1302
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object p1, p1, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object p1

    .line 1304
    :cond_c
    :goto_5
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1305
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lantlr/GrammarSymbol;

    .line 1306
    instance-of v4, v2, Lantlr/RuleSymbol;

    if-eqz v4, :cond_c

    .line 1307
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v6, "  \""

    invoke-direct {v4, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    check-cast v2, Lantlr/RuleSymbol;

    invoke-virtual {v2}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, "\","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 1309
    :cond_d
    const-string p1, "};"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1315
    :cond_e
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genNextToken()V

    .line 1318
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object p1, p1, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object p1

    move v2, v0

    .line 1320
    :goto_6
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1321
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lantlr/RuleSymbol;

    .line 1323
    invoke-virtual {v4}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v6

    const-string v7, "mnextToken"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_f

    add-int/lit8 v6, v2, 0x1

    .line 1324
    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-virtual {p0, v4, v0, v2, v7}, Lantlr/CSharpCodeGenerator;->genRule(Lantlr/RuleSymbol;ZILantlr/TokenManager;)V

    move v2, v6

    .line 1326
    :cond_f
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->exitIfError()V

    goto :goto_6

    .line 1330
    :cond_10
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p1, p1, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz p1, :cond_11

    .line 1331
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genSemPredMap()V

    .line 1334
    :cond_11
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->bitsetsUsed:Lantlr/collections/impl/Vector;

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v0, Lantlr/LexerGrammar;

    iget-object v0, v0, Lantlr/LexerGrammar;->charVocabulary:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0}, Lantlr/collections/impl/BitSet;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lantlr/CSharpCodeGenerator;->genBitsets(Lantlr/collections/impl/Vector;I)V

    .line 1336
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1337
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1338
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1340
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1342
    sget-object p1, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz p1, :cond_12

    .line 1343
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1, v0}, Lantlr/CSharpNameSpace;->emitClosures(Ljava/io/PrintWriter;)V

    .line 1346
    :cond_12
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    .line 1347
    iput-object v8, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    return-void
.end method

.method public genBody(Lantlr/ParserGrammar;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1383
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v0}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->setupOutput(Ljava/lang/String;)V

    .line 1385
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    iput-boolean v0, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    const/4 v0, 0x0

    .line 1387
    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1390
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genHeader()V

    .line 1392
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1395
    sget-object v1, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz v1, :cond_0

    .line 1396
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {v1, v3}, Lantlr/CSharpNameSpace;->emitDeclarations(Ljava/io/PrintWriter;)V

    .line 1397
    :cond_0
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1400
    const-string v1, "// Generate the header common to all output files."

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1401
    const-string v1, "using System;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1402
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1403
    const-string v1, "using TokenBuffer              = antlr.TokenBuffer;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1404
    const-string v1, "using TokenStreamException     = antlr.TokenStreamException;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1405
    const-string v1, "using TokenStreamIOException   = antlr.TokenStreamIOException;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1406
    const-string v1, "using ANTLRException           = antlr.ANTLRException;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1408
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v1

    .line 1409
    const-string v4, "."

    invoke-virtual {p0, v1, v4}, Lantlr/CSharpCodeGenerator;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1410
    new-instance v5, Ljava/lang/StringBuffer;

    const-string v6, "using "

    invoke-direct {v5, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    array-length v6, v4

    sub-int/2addr v6, v3

    aget-object v4, v4, v6

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " = antlr."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v4, ";"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1412
    const-string v1, "using Token                    = antlr.Token;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1413
    const-string v1, "using IToken                   = antlr.IToken;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1414
    const-string v1, "using TokenStream              = antlr.TokenStream;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1415
    const-string v1, "using RecognitionException     = antlr.RecognitionException;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1416
    const-string v1, "using NoViableAltException     = antlr.NoViableAltException;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1417
    const-string v1, "using MismatchedTokenException = antlr.MismatchedTokenException;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1418
    const-string v1, "using SemanticException        = antlr.SemanticException;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1419
    const-string v1, "using ParserSharedInputState   = antlr.ParserSharedInputState;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1420
    const-string v1, "using BitSet                   = antlr.collections.impl.BitSet;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1421
    iget-boolean v1, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    if-eqz v1, :cond_1

    .line 1422
    const-string v1, "using AST                      = antlr.collections.AST;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1423
    const-string v1, "using ASTPair                  = antlr.ASTPair;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1424
    const-string v1, "using ASTFactory               = antlr.ASTFactory;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1425
    const-string v1, "using ASTArray                 = antlr.collections.impl.ASTArray;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1429
    :cond_1
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->preambleAction:Lantlr/Token;

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1433
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->superClass:Ljava/lang/String;

    .line 1436
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    if-eqz v1, :cond_2

    .line 1434
    iget-object v1, v4, Lantlr/Grammar;->superClass:Ljava/lang/String;

    goto :goto_0

    .line 1436
    :cond_2
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v5, "antlr."

    invoke-direct {v1, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1439
    :goto_0
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v4, :cond_3

    .line 1440
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 1443
    :cond_3
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v5, "classHeaderPrefix"

    invoke-virtual {v4, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lantlr/Token;

    .line 1444
    const-string v5, "\""

    const-string v6, "public "

    if-nez v4, :cond_4

    .line 1445
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 1448
    :cond_4
    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_5

    .line 1450
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 1453
    :cond_5
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v7, " "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1457
    :goto_1
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v7, "class "

    invoke-direct {v4, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v7}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v7, " : "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1459
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v4, "classHeaderSuffix"

    invoke-virtual {v1, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/Token;

    if-eqz v1, :cond_6

    .line 1461
    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 1463
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "              , "

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1465
    :cond_6
    const-string v1, "{"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1466
    iget v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v4, v3

    iput v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1469
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->genTokenDefinitions(Lantlr/TokenManager;)V

    .line 1473
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v4, :cond_9

    .line 1474
    const-string v4, "private static readonly string[] _ruleNames = new string[] {"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1475
    iget v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v4, v3

    iput v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1477
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v4}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v4

    .line 1479
    :cond_7
    :goto_2
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1480
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lantlr/GrammarSymbol;

    .line 1481
    instance-of v7, v5, Lantlr/RuleSymbol;

    if-eqz v7, :cond_7

    .line 1482
    new-instance v7, Ljava/lang/StringBuffer;

    const-string v8, "  \""

    invoke-direct {v7, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    check-cast v5, Lantlr/RuleSymbol;

    invoke-virtual {v5}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v7, "\","

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 1484
    :cond_8
    iget v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v4, v3

    iput v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1485
    const-string v4, "};"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1489
    :cond_9
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v5}, Lantlr/Token;->getLine()I

    move-result v5

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v8, 0x0

    invoke-virtual {p0, v4, v5, v7, v8}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1494
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1495
    const-string v4, "protected void initialize()"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1496
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1497
    iget v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v4, v3

    iput v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1498
    const-string v4, "tokenNames = tokenNames_;"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1500
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->buildAST:Z

    if-eqz v4, :cond_a

    .line 1501
    const-string v4, "initializeFactory();"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1505
    :cond_a
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v4, :cond_b

    .line 1506
    const-string v4, "ruleNames  = _ruleNames;"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1507
    const-string v4, "semPredNames = _semPredNames;"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1508
    const-string v4, "setupDebugging(tokenBuf);"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1510
    :cond_b
    iget v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v4, v3

    iput v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1511
    const-string v4, "}"

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1512
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1514
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1515
    new-instance v5, Ljava/lang/StringBuffer;

    const-string v7, "protected "

    invoke-direct {v5, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v9, "(TokenBuffer tokenBuf, int k) : base(tokenBuf, k)"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1516
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1517
    iget v5, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v5, v3

    iput v5, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1518
    const-string v5, "initialize();"

    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1519
    iget v9, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v9, v3

    iput v9, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1520
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1521
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1523
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v10, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v10}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, "(TokenBuffer tokenBuf) : this(tokenBuf,"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    iget-object v10, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v10, v10, Lantlr/Grammar;->maxk:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1524
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1525
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1526
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1529
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v7}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v9, "(TokenStream lexer, int k) : base(lexer,k)"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1530
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1531
    iget v7, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v7, v3

    iput v7, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1532
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1533
    iget v7, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v7, v3

    iput v7, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1534
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1535
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1537
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v9, "(TokenStream lexer) : this(lexer,"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v9, v9, Lantlr/Grammar;->maxk:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1538
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1539
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1540
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1542
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v6}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, "(ParserSharedInputState state) : base(state,"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    iget-object v7, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1543
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1544
    iget v6, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v6, v3

    iput v6, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1545
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1546
    iget v5, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v5, v3

    iput v5, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1547
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1548
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1550
    new-instance v5, Ljava/util/Vector;

    const/16 v6, 0x64

    invoke-direct {v5, v6}, Ljava/util/Vector;-><init>(I)V

    iput-object v5, p0, Lantlr/CSharpCodeGenerator;->astTypes:Ljava/util/Vector;

    .line 1553
    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v5}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v5

    move v6, v0

    .line 1555
    :goto_3
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_e

    .line 1556
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lantlr/GrammarSymbol;

    .line 1557
    instance-of v9, v7, Lantlr/RuleSymbol;

    if-eqz v9, :cond_d

    .line 1558
    check-cast v7, Lantlr/RuleSymbol;

    .line 1559
    iget-object v9, v7, Lantlr/RuleSymbol;->references:Lantlr/collections/impl/Vector;

    invoke-virtual {v9}, Lantlr/collections/impl/Vector;->size()I

    move-result v9

    if-nez v9, :cond_c

    move v9, v3

    goto :goto_4

    :cond_c
    move v9, v0

    :goto_4
    add-int/lit8 v10, v6, 0x1

    iget-object v11, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v11, v11, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-virtual {p0, v7, v9, v6, v11}, Lantlr/CSharpCodeGenerator;->genRule(Lantlr/RuleSymbol;ZILantlr/TokenManager;)V

    move v6, v10

    .line 1561
    :cond_d
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->exitIfError()V

    goto :goto_3

    .line 1563
    :cond_e
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v0, :cond_f

    .line 1567
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v5, "public new "

    invoke-direct {v0, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v5, " getAST()"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1568
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1569
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v3

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1570
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v5, "return ("

    invoke-direct {v0, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v5, ") returnAST;"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1571
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v3

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1572
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1573
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1578
    :cond_f
    const-string v0, "private void initializeFactory()"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1579
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1580
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v3

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1581
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_11

    .line 1582
    const-string v0, "if (astFactory == null)"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1583
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1584
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v3

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1585
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v0, :cond_10

    .line 1587
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "astFactory = new ASTFactory(\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "\");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 1590
    :cond_10
    const-string v0, "astFactory = new ASTFactory();"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1591
    :goto_5
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v3

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1592
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1593
    const-string v0, "initializeASTFactory( astFactory );"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1595
    :cond_11
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v3

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1596
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1597
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genInitFactory(Lantlr/Grammar;)V

    .line 1600
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genTokenStrings()V

    .line 1603
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->bitsetsUsed:Lantlr/collections/impl/Vector;

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v0}, Lantlr/TokenManager;->maxTokenType()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lantlr/CSharpCodeGenerator;->genBitsets(Lantlr/collections/impl/Vector;I)V

    .line 1606
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p1, p1, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz p1, :cond_12

    .line 1607
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genSemPredMap()V

    .line 1610
    :cond_12
    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1611
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v3

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1612
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1614
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v3

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1616
    sget-object p1, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz p1, :cond_13

    .line 1617
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1, v0}, Lantlr/CSharpNameSpace;->emitClosures(Ljava/io/PrintWriter;)V

    .line 1620
    :cond_13
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    .line 1621
    iput-object v8, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    return-void
.end method

.method public genBody(Lantlr/TreeWalkerGrammar;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1628
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {p1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->setupOutput(Ljava/lang/String;)V

    .line 1630
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p1, p1, Lantlr/Grammar;->buildAST:Z

    iput-boolean p1, p0, Lantlr/CSharpCodeGenerator;->genAST:Z

    const/4 p1, 0x0

    .line 1631
    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1634
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genHeader()V

    .line 1636
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1639
    sget-object v0, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz v0, :cond_0

    .line 1640
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {v0, v2}, Lantlr/CSharpNameSpace;->emitDeclarations(Ljava/io/PrintWriter;)V

    .line 1641
    :cond_0
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1644
    const-string v0, "// Generate header specific to the tree-parser CSharp file"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1645
    const-string v0, "using System;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1646
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1647
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "using "

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v3}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, " = antlr."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v3}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, ";"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1648
    const-string v0, "using Token                    = antlr.Token;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1649
    const-string v0, "using IToken                   = antlr.IToken;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1650
    const-string v0, "using AST                      = antlr.collections.AST;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1651
    const-string v0, "using RecognitionException     = antlr.RecognitionException;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1652
    const-string v0, "using ANTLRException           = antlr.ANTLRException;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1653
    const-string v0, "using NoViableAltException     = antlr.NoViableAltException;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1654
    const-string v0, "using MismatchedTokenException = antlr.MismatchedTokenException;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1655
    const-string v0, "using SemanticException        = antlr.SemanticException;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1656
    const-string v0, "using BitSet                   = antlr.collections.impl.BitSet;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1657
    const-string v0, "using ASTPair                  = antlr.ASTPair;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1658
    const-string v0, "using ASTFactory               = antlr.ASTFactory;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1659
    const-string v0, "using ASTArray                 = antlr.collections.impl.ASTArray;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1662
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->preambleAction:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1666
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->superClass:Ljava/lang/String;

    .line 1670
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    if-eqz v0, :cond_1

    .line 1667
    iget-object v0, v3, Lantlr/Grammar;->superClass:Ljava/lang/String;

    goto :goto_0

    .line 1670
    :cond_1
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v4, "antlr."

    invoke-direct {v0, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1672
    :goto_0
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1675
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 1676
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 1679
    :cond_2
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v4, "classHeaderPrefix"

    invoke-virtual {v3, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lantlr/Token;

    .line 1680
    const-string v4, "public "

    const-string v5, "\""

    if-nez v3, :cond_3

    .line 1681
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 1684
    :cond_3
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    .line 1686
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 1689
    :cond_4
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v6, " "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1693
    :goto_1
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v6, "class "

    invoke-direct {v3, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v6}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v6, " : "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1694
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v3, "classHeaderSuffix"

    invoke-virtual {v0, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lantlr/Token;

    if-eqz v0, :cond_5

    .line 1696
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1698
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v5, "              , "

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1701
    :cond_5
    const-string v0, "{"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1702
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v3, v2

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1705
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->genTokenDefinitions(Lantlr/TokenManager;)V

    .line 1708
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v5}, Lantlr/Token;->getLine()I

    move-result v5

    iget-object v6, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v7, 0x0

    invoke-virtual {p0, v3, v5, v6, v7}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 1713
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v4}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v4, "()"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1714
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1715
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v3, v2

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1716
    const-string v3, "tokenNames = tokenNames_;"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1717
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v3, v2

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1718
    const-string v3, "}"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1719
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1721
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, p0, Lantlr/CSharpCodeGenerator;->astTypes:Ljava/util/Vector;

    .line 1723
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v4}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v4

    move v5, p1

    .line 1726
    :goto_2
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_8

    .line 1727
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lantlr/GrammarSymbol;

    .line 1728
    instance-of v8, v6, Lantlr/RuleSymbol;

    if-eqz v8, :cond_7

    .line 1729
    check-cast v6, Lantlr/RuleSymbol;

    .line 1730
    iget-object v8, v6, Lantlr/RuleSymbol;->references:Lantlr/collections/impl/Vector;

    invoke-virtual {v8}, Lantlr/collections/impl/Vector;->size()I

    move-result v8

    if-nez v8, :cond_6

    move v8, v2

    goto :goto_3

    :cond_6
    move v8, p1

    :goto_3
    add-int/lit8 v9, v5, 0x1

    iget-object v10, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v10, v10, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-virtual {p0, v6, v8, v5, v10}, Lantlr/CSharpCodeGenerator;->genRule(Lantlr/RuleSymbol;ZILantlr/TokenManager;)V

    move v5, v9

    .line 1732
    :cond_7
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->exitIfError()V

    goto :goto_2

    .line 1735
    :cond_8
    iget-boolean p1, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz p1, :cond_9

    .line 1739
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v4, "public new "

    invoke-direct {p1, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v4, " getAST()"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1740
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1741
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr p1, v2

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1742
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "return ("

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ") returnAST;"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1743
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v2

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1744
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1745
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1749
    :cond_9
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genInitFactory(Lantlr/Grammar;)V

    .line 1752
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genTokenStrings()V

    .line 1755
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->bitsetsUsed:Lantlr/collections/impl/Vector;

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v0}, Lantlr/TokenManager;->maxTokenType()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lantlr/CSharpCodeGenerator;->genBitsets(Lantlr/collections/impl/Vector;I)V

    .line 1758
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v2

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1759
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1760
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1762
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr p1, v2

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1764
    sget-object p1, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz p1, :cond_a

    .line 1765
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1, v0}, Lantlr/CSharpNameSpace;->emitClosures(Ljava/io/PrintWriter;)V

    .line 1768
    :cond_a
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    .line 1769
    iput-object v7, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    return-void
.end method

.method protected genCases(Lantlr/collections/impl/BitSet;)V
    .locals 8

    .line 1776
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "genCases("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1779
    :cond_0
    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->toArray()[I

    move-result-object p1

    .line 1781
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    const/4 v2, 0x0

    move v4, v1

    move v5, v4

    move v3, v2

    .line 1784
    :goto_1
    array-length v6, p1

    const-string v7, ""

    if-ge v3, v6, :cond_4

    if-ne v5, v1, :cond_2

    .line 1786
    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_2

    .line 1788
    :cond_2
    const-string v4, "  "

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 1790
    :goto_2
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v6, "case "

    invoke-direct {v4, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    aget v6, p1, v3

    invoke-direct {p0, v6}, Lantlr/CSharpCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v6, ":"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    if-ne v5, v0, :cond_3

    .line 1792
    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    move v4, v1

    move v5, v4

    goto :goto_3

    :cond_3
    add-int/lit8 v5, v5, 0x1

    move v4, v2

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    if-nez v4, :cond_5

    .line 1802
    invoke-virtual {p0, v7}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/CSharpBlockFinishingInfo;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1823
    new-instance v2, Lantlr/CSharpBlockFinishingInfo;

    invoke-direct {v2}, Lantlr/CSharpBlockFinishingInfo;-><init>()V

    .line 1824
    iget-boolean v3, v0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v3, :cond_0

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "genCommonBlock("

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1827
    :cond_0
    iget-boolean v3, v0, Lantlr/CSharpCodeGenerator;->genAST:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    .line 1828
    invoke-virtual {v1}, Lantlr/AlternativeBlock;->getAutoGen()Z

    move-result v6

    if-eqz v6, :cond_1

    move v6, v4

    goto :goto_0

    :cond_1
    move v6, v5

    :goto_0
    iput-boolean v6, v0, Lantlr/CSharpCodeGenerator;->genAST:Z

    .line 1830
    iget-boolean v6, v0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v6, :cond_2

    .line 1831
    invoke-virtual {v1}, Lantlr/AlternativeBlock;->getAutoGen()Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v4

    goto :goto_1

    :cond_2
    move v7, v5

    :goto_1
    iput-boolean v7, v0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 1834
    iget-boolean v7, v1, Lantlr/AlternativeBlock;->not:Z

    const-string v8, ""

    if-eqz v7, :cond_8

    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v9, v9, Lantlr/LexerGrammar;

    invoke-interface {v7, v1, v9}, Lantlr/LLkGrammarAnalyzer;->subruleCanBeInverted(Lantlr/AlternativeBlock;Z)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 1837
    iget-boolean v3, v0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v3, :cond_3

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "special case: ~(subrule)"

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1838
    :cond_3
    iget-object v3, v0, Lantlr/CSharpCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v3, v4, v1}, Lantlr/LLkGrammarAnalyzer;->look(ILantlr/AlternativeBlock;)Lantlr/Lookahead;

    move-result-object v3

    .line 1840
    invoke-virtual {v1}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    iget v4, v0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    if-nez v4, :cond_4

    .line 1841
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    iget-object v5, v0, Lantlr/CSharpCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, ";"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1845
    :cond_4
    invoke-direct/range {p0 .. p1}, Lantlr/CSharpCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 1848
    iget-object v1, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/TreeWalkerGrammar;

    if-eqz v1, :cond_6

    .line 1849
    iget-boolean v1, v0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v1, :cond_5

    .line 1850
    const-string v8, "(AST)_t,"

    goto :goto_2

    .line 1852
    :cond_5
    const-string v8, "_t,"

    .line 1856
    :cond_6
    :goto_2
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v4, "match("

    invoke-direct {v1, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v3, v3, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->markBitsetForGen(Lantlr/collections/impl/BitSet;)I

    move-result v3

    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, ");"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1859
    iget-object v1, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/TreeWalkerGrammar;

    if-eqz v1, :cond_7

    .line 1861
    const-string v1, "_t = _t.getNextSibling();"

    invoke-virtual {v0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_7
    return-object v2

    .line 1867
    :cond_8
    invoke-virtual {v1}, Lantlr/AlternativeBlock;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v7

    invoke-virtual {v7}, Lantlr/collections/impl/Vector;->size()I

    move-result v7

    if-ne v7, v4, :cond_b

    .line 1869
    invoke-virtual {v1, v5}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v7

    .line 1871
    iget-object v9, v7, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v9, :cond_9

    .line 1873
    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v10, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v10}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v5}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v11

    iget-object v11, v11, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v11}, Lantlr/SynPredBlock;->getLine()I

    move-result v11

    invoke-virtual {v1, v5}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v12

    iget-object v12, v12, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v12}, Lantlr/SynPredBlock;->getColumn()I

    move-result v12

    const-string v13, "Syntactic predicate superfluous for single alternative"

    invoke-virtual {v9, v13, v10, v11, v12}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    :cond_9
    if-eqz p2, :cond_b

    .line 1882
    iget-object v3, v7, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-eqz v3, :cond_a

    .line 1885
    iget-object v3, v7, Lantlr/Alternative;->semPred:Ljava/lang/String;

    iget v4, v1, Lantlr/AlternativeBlock;->line:I

    invoke-virtual {v0, v3, v4}, Lantlr/CSharpCodeGenerator;->genSemPred(Ljava/lang/String;I)V

    .line 1887
    :cond_a
    invoke-virtual {v0, v7, v1}, Lantlr/CSharpCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V

    return-object v2

    :cond_b
    move v7, v5

    move v9, v7

    .line 1902
    :goto_3
    invoke-virtual {v1}, Lantlr/AlternativeBlock;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v10

    invoke-virtual {v10}, Lantlr/collections/impl/Vector;->size()I

    move-result v10

    if-ge v7, v10, :cond_d

    .line 1904
    invoke-virtual {v1, v7}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v10

    .line 1905
    invoke-static {v10}, Lantlr/CSharpCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v10

    if-eqz v10, :cond_c

    add-int/lit8 v9, v9, 0x1

    :cond_c
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 1911
    :cond_d
    iget v7, v0, Lantlr/CSharpCodeGenerator;->makeSwitchThreshold:I

    const-string v10, "_t = ASTNULL;"

    const-string v11, "}"

    const-string v12, "{"

    if-lt v9, v7, :cond_13

    .line 1914
    invoke-direct {v0, v4}, Lantlr/CSharpCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object v7

    .line 1917
    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v9, v9, Lantlr/TreeWalkerGrammar;

    if-eqz v9, :cond_e

    .line 1919
    const-string v9, "if (null == _t)"

    invoke-virtual {v0, v9}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1920
    iget v9, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v9, v4

    iput v9, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1921
    invoke-virtual {v0, v10}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1922
    iget v9, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v9, v4

    iput v9, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1924
    :cond_e
    new-instance v9, Ljava/lang/StringBuffer;

    const-string v13, "switch ( "

    invoke-direct {v9, v13}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v9, " )"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1925
    invoke-virtual {v0, v12}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1928
    iget v7, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/2addr v7, v4

    iput v7, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    move v7, v5

    .line 1930
    :goto_4
    iget-object v9, v1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v9}, Lantlr/collections/impl/Vector;->size()I

    move-result v9

    if-ge v7, v9, :cond_12

    .line 1932
    invoke-virtual {v1, v7}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v9

    .line 1935
    invoke-static {v9}, Lantlr/CSharpCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v13

    if-nez v13, :cond_f

    move/from16 v16, v4

    goto :goto_5

    .line 1939
    :cond_f
    iget-object v13, v9, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v13, v13, v4

    .line 1940
    iget-object v14, v13, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v14}, Lantlr/collections/impl/BitSet;->degree()I

    move-result v14

    if-nez v14, :cond_10

    invoke-virtual {v13}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v14

    if-nez v14, :cond_10

    .line 1942
    iget-object v13, v0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v14, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v14}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v9, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v15}, Lantlr/AlternativeElement;->getLine()I

    move-result v15

    iget-object v9, v9, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v9}, Lantlr/AlternativeElement;->getColumn()I

    move-result v9

    move/from16 v16, v4

    const-string v4, "Alternate omitted due to empty prediction set"

    invoke-virtual {v13, v4, v14, v15, v9}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_5

    :cond_10
    move/from16 v16, v4

    .line 1948
    iget-object v4, v13, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->genCases(Lantlr/collections/impl/BitSet;)V

    .line 1949
    invoke-virtual {v0, v12}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1950
    iget v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1951
    iget v4, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 1952
    invoke-virtual {v0, v9, v1}, Lantlr/CSharpCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V

    .line 1953
    const-string v4, "break;"

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1954
    iget v4, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v9, v4, -0x1

    iput v9, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v9, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-ne v4, v9, :cond_11

    .line 1955
    iput v5, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 1956
    :cond_11
    iget v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1957
    invoke-virtual {v0, v11}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :goto_5
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v16

    goto :goto_4

    :cond_12
    move/from16 v16, v4

    .line 1960
    const-string v4, "default:"

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1961
    iget v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    move/from16 v4, v16

    goto :goto_6

    :cond_13
    move/from16 v16, v4

    move v4, v5

    .line 1977
    :goto_6
    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v7, v7, Lantlr/LexerGrammar;

    if-eqz v7, :cond_14

    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    goto :goto_7

    :cond_14
    move v7, v5

    :goto_7
    move v9, v5

    move v13, v9

    :goto_8
    if-ltz v7, :cond_2a

    .line 1979
    iget-boolean v14, v0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v14, :cond_15

    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuffer;

    const-string v5, "checking depth "

    invoke-direct {v15, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_15
    const/4 v5, 0x0

    .line 1980
    :goto_9
    iget-object v14, v1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v14}, Lantlr/collections/impl/Vector;->size()I

    move-result v14

    if-ge v5, v14, :cond_29

    .line 1981
    invoke-virtual {v1, v5}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v14

    .line 1982
    iget-boolean v15, v0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v15, :cond_16

    sget-object v15, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 p2, v4

    new-instance v4, Ljava/lang/StringBuffer;

    move-object/from16 v17, v8

    const-string v8, "genAlt: "

    invoke-direct {v4, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_a

    :cond_16
    move/from16 p2, v4

    move-object/from16 v17, v8

    :goto_a
    if-eqz p2, :cond_17

    .line 1987
    invoke-static {v14}, Lantlr/CSharpCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 1989
    iget-boolean v4, v0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v4, :cond_1a

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v8, "ignoring alt because it was in the switch"

    invoke-virtual {v4, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_c

    .line 1996
    :cond_17
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/LexerGrammar;

    if-eqz v4, :cond_1c

    .line 2000
    iget v4, v14, Lantlr/Alternative;->lookaheadDepth:I

    const v8, 0x7fffffff

    if-ne v4, v8, :cond_18

    .line 2004
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v4, v4, Lantlr/Grammar;->maxk:I

    :cond_18
    move/from16 v8, v16

    :goto_b
    if-lt v4, v8, :cond_19

    .line 2006
    iget-object v8, v14, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v8, v8, v4

    invoke-virtual {v8}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v8

    if-eqz v8, :cond_19

    add-int/lit8 v4, v4, -0x1

    const/4 v8, 0x1

    goto :goto_b

    :cond_19
    if-eq v4, v7, :cond_1b

    .line 2015
    iget-boolean v8, v0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v8, :cond_1a

    .line 2016
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuffer;

    const-string v15, "ignoring alt because effectiveDepth!=altDepth;"

    invoke-direct {v14, v15}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v14, "!="

    invoke-virtual {v4, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1a
    :goto_c
    move-object/from16 v22, v2

    move/from16 v18, v5

    move/from16 v19, v7

    goto/16 :goto_13

    .line 2019
    :cond_1b
    invoke-virtual {v0, v14, v4}, Lantlr/CSharpCodeGenerator;->lookaheadIsEmpty(Lantlr/Alternative;I)Z

    move-result v8

    .line 2020
    invoke-virtual {v0, v14, v4}, Lantlr/CSharpCodeGenerator;->getLookaheadTestExpression(Lantlr/Alternative;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_d

    .line 2024
    :cond_1c
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v4, v4, Lantlr/Grammar;->maxk:I

    invoke-virtual {v0, v14, v4}, Lantlr/CSharpCodeGenerator;->lookaheadIsEmpty(Lantlr/Alternative;I)Z

    move-result v8

    .line 2025
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v4, v4, Lantlr/Grammar;->maxk:I

    invoke-virtual {v0, v14, v4}, Lantlr/CSharpCodeGenerator;->getLookaheadTestExpression(Lantlr/Alternative;I)Ljava/lang/String;

    move-result-object v4

    .line 2030
    :goto_d
    iget-object v15, v14, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    const/16 v16, 0x1

    aget-object v15, v15, v16

    iget-object v15, v15, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v15}, Lantlr/collections/impl/BitSet;->degree()I

    move-result v15

    move/from16 v18, v5

    const/16 v5, 0x7f

    move/from16 v19, v7

    const-string v7, "if "

    move/from16 v20, v8

    const-string v8, "else if "

    if-le v15, v5, :cond_1e

    invoke-static {v14}, Lantlr/CSharpCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v5

    if-eqz v5, :cond_1e

    if-nez v9, :cond_1d

    .line 2035
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2036
    invoke-virtual {v0, v12}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_e

    .line 2039
    :cond_1d
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2040
    invoke-virtual {v0, v12}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :goto_e
    move-object/from16 v22, v2

    move/from16 v20, v9

    move/from16 v21, v13

    goto/16 :goto_11

    .line 2043
    :cond_1e
    const-string v5, "else {"

    if-eqz v20, :cond_20

    iget-object v15, v14, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-nez v15, :cond_20

    iget-object v15, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-nez v15, :cond_20

    if-nez v9, :cond_1f

    .line 2052
    invoke-virtual {v0, v12}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_f

    .line 2055
    :cond_1f
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :goto_f
    const/4 v4, 0x0

    .line 2057
    iput-boolean v4, v2, Lantlr/CSharpBlockFinishingInfo;->needAnErrorClause:Z

    goto :goto_e

    .line 2063
    :cond_20
    iget-object v15, v14, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-eqz v15, :cond_23

    .line 2067
    new-instance v15, Lantlr/ActionTransInfo;

    invoke-direct {v15}, Lantlr/ActionTransInfo;-><init>()V

    move/from16 v20, v9

    .line 2068
    iget-object v9, v14, Lantlr/Alternative;->semPred:Ljava/lang/String;

    move/from16 v21, v13

    iget v13, v1, Lantlr/AlternativeBlock;->line:I

    move-object/from16 v22, v2

    iget-object v2, v0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v0, v9, v13, v2, v15}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v2

    .line 2075
    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v9, v9, Lantlr/ParserGrammar;

    const-string v13, "))"

    const-string v15, "("

    if-nez v9, :cond_21

    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v9, v9, Lantlr/LexerGrammar;

    if-eqz v9, :cond_22

    :cond_21
    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v9, v9, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v9, :cond_22

    .line 2077
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v15}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v9, "&& fireSemanticPredicateEvaluated(antlr.debug.SemanticPredicateEventArgs.PREDICTING,"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {v9, v2}, Lantlr/CharFormatter;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Lantlr/CSharpCodeGenerator;->addSemPred(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v9, ","

    invoke-virtual {v4, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_10

    .line 2081
    :cond_22
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v15}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v9, "&&("

    invoke-virtual {v4, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_10

    :cond_23
    move-object/from16 v22, v2

    move/from16 v20, v9

    move/from16 v21, v13

    :goto_10
    if-lez v20, :cond_25

    .line 2087
    iget-object v2, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v2, :cond_24

    .line 2088
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2089
    iget v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2090
    iget v2, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 2091
    iget-object v2, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v0, v2, v4}, Lantlr/CSharpCodeGenerator;->genSynPred(Lantlr/SynPredBlock;Ljava/lang/String;)V

    add-int/lit8 v13, v21, 0x1

    goto :goto_12

    .line 2095
    :cond_24
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, " {"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_11

    .line 2099
    :cond_25
    iget-object v2, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v2, :cond_26

    .line 2100
    iget-object v2, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v0, v2, v4}, Lantlr/CSharpCodeGenerator;->genSynPred(Lantlr/SynPredBlock;Ljava/lang/String;)V

    goto :goto_11

    .line 2105
    :cond_26
    iget-object v2, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_27

    .line 2106
    const-string v2, "if (_t == null)"

    invoke-virtual {v0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2107
    iget v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2108
    invoke-virtual {v0, v10}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2109
    iget v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2111
    :cond_27
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2112
    invoke-virtual {v0, v12}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :goto_11
    move/from16 v13, v21

    .line 2117
    :goto_12
    iget v2, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v9, v20, 0x1

    .line 2120
    iget v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2121
    invoke-virtual {v0, v14, v1}, Lantlr/CSharpCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V

    .line 2122
    iget v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2124
    iget v2, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v4, v2, -0x1

    iput v4, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v4, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-ne v2, v4, :cond_28

    const/4 v4, 0x0

    .line 2125
    iput v4, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 2126
    :cond_28
    invoke-virtual {v0, v11}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :goto_13
    add-int/lit8 v5, v18, 0x1

    move/from16 v4, p2

    move-object/from16 v8, v17

    move/from16 v7, v19

    move-object/from16 v2, v22

    const/16 v16, 0x1

    goto/16 :goto_9

    :cond_29
    move/from16 v19, v7

    add-int/lit8 v7, v19, -0x1

    const/16 v16, 0x1

    goto/16 :goto_8

    :cond_2a
    move-object/from16 v22, v2

    move/from16 p2, v4

    const/4 v1, 0x1

    :goto_14
    if-gt v1, v13, :cond_2c

    .line 2132
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2133
    iget v2, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v4, v2, -0x1

    iput v4, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v4, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    if-ne v2, v4, :cond_2b

    const/4 v4, 0x0

    .line 2134
    iput v4, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 2138
    :cond_2c
    iput-boolean v3, v0, Lantlr/CSharpCodeGenerator;->genAST:Z

    .line 2141
    iput-boolean v6, v0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz p2, :cond_2f

    .line 2145
    iget v1, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/16 v16, 0x1

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2146
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "break; }"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v22

    iput-object v1, v2, Lantlr/CSharpBlockFinishingInfo;->postscript:Ljava/lang/String;

    .line 2147
    iget v1, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    add-int/lit8 v3, v1, -0x1

    iput v3, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    iget v3, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    const/4 v4, 0x0

    if-ne v1, v3, :cond_2d

    .line 2148
    iput v4, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    :cond_2d
    const/4 v0, 0x1

    .line 2149
    iput-boolean v0, v2, Lantlr/CSharpBlockFinishingInfo;->generatedSwitch:Z

    if-lez v9, :cond_2e

    move v4, v0

    .line 2150
    :cond_2e
    iput-boolean v4, v2, Lantlr/CSharpBlockFinishingInfo;->generatedAnIf:Z

    return-object v2

    :cond_2f
    move-object/from16 v2, v22

    const/4 v0, 0x1

    const/4 v4, 0x0

    .line 2155
    iput-object v8, v2, Lantlr/CSharpBlockFinishingInfo;->postscript:Ljava/lang/String;

    .line 2156
    iput-boolean v4, v2, Lantlr/CSharpBlockFinishingInfo;->generatedSwitch:Z

    if-lez v9, :cond_30

    move v4, v0

    .line 2157
    :cond_30
    iput-boolean v4, v2, Lantlr/CSharpBlockFinishingInfo;->generatedAnIf:Z

    return-object v2
.end method

.method protected genHeader()V
    .locals 3

    .line 2448
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "// $ANTLR "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    sget-object v1, Lantlr/Tool;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ": \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v2, v2, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lantlr/Tool;->fileMinusPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "\" -> \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".cs\"$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method public genInitFactory(Lantlr/Grammar;)V
    .locals 6

    .line 1351
    iget-boolean v0, p1, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_2

    .line 1355
    const-string v0, "static public void initializeASTFactory( ASTFactory factory )"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1356
    const-string v0, "{"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1357
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1359
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "factory.setMaxNodeType("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v1}, Lantlr/TokenManager;->maxTokenType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 1363
    iget-object v0, p1, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v0}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object v0

    const/4 v1, 0x0

    .line 1364
    :goto_0
    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1365
    invoke-virtual {v0, v1}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 1367
    iget-object v3, p1, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v3, v2}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1368
    invoke-virtual {v3}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1369
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "factory.setTokenTypeASTNodeType("

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, ", \""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v3}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "\");"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1374
    :cond_1
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 1375
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method protected genMatch(Lantlr/GrammarAtom;)V
    .locals 2

    .line 2466
    instance-of v0, p1, Lantlr/StringLiteralElement;

    if-eqz v0, :cond_1

    .line 2467
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_0

    .line 2468
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genMatchUsingAtomText(Lantlr/GrammarAtom;)V

    return-void

    .line 2471
    :cond_0
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genMatchUsingAtomTokenType(Lantlr/GrammarAtom;)V

    return-void

    .line 2474
    :cond_1
    instance-of v0, p1, Lantlr/CharLiteralElement;

    if-eqz v0, :cond_3

    .line 2475
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_2

    .line 2476
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genMatchUsingAtomText(Lantlr/GrammarAtom;)V

    return-void

    .line 2479
    :cond_2
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "cannot ref character literals in grammar: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->error(Ljava/lang/String;)V

    return-void

    .line 2482
    :cond_3
    instance-of v0, p1, Lantlr/TokenRefElement;

    if-eqz v0, :cond_4

    .line 2483
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genMatchUsingAtomText(Lantlr/GrammarAtom;)V

    return-void

    .line 2484
    :cond_4
    instance-of v0, p1, Lantlr/WildcardElement;

    if-eqz v0, :cond_5

    .line 2485
    check-cast p1, Lantlr/WildcardElement;

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->gen(Lantlr/WildcardElement;)V

    :cond_5
    return-void
.end method

.method protected genMatch(Lantlr/collections/impl/BitSet;)V
    .locals 0

    return-void
.end method

.method protected genMatchUsingAtomText(Lantlr/GrammarAtom;)V
    .locals 3

    .line 2491
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_1

    .line 2492
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v0, :cond_0

    .line 2493
    const-string v0, "(AST)_t,"

    goto :goto_0

    .line 2495
    :cond_0
    const-string v0, "_t,"

    goto :goto_0

    .line 2491
    :cond_1
    const-string v0, ""

    .line 2499
    :goto_0
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    const/4 v2, 0x3

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result v1

    if-ne v1, v2, :cond_3

    .line 2500
    :cond_2
    invoke-direct {p0}, Lantlr/CSharpCodeGenerator;->declareSaveIndexVariableIfNeeded()V

    .line 2501
    const-string v1, "_saveIndex = text.Length;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2504
    :cond_3
    iget-boolean v1, p1, Lantlr/GrammarAtom;->not:Z

    if-eqz v1, :cond_4

    const-string v1, "matchNot("

    goto :goto_1

    :cond_4
    const-string v1, "match("

    :goto_1
    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 2505
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2508
    iget-object v0, p1, Lantlr/GrammarAtom;->atomText:Ljava/lang/String;

    const-string v1, "EOF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2510
    const-string v0, "Token.EOF_TYPE"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_2

    .line 2513
    :cond_5
    iget-object v0, p1, Lantlr/GrammarAtom;->atomText:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2515
    :goto_2
    const-string v0, ");"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2517
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->saveText:Z

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result p1

    if-ne p1, v2, :cond_7

    .line 2518
    :cond_6
    invoke-direct {p0}, Lantlr/CSharpCodeGenerator;->declareSaveIndexVariableIfNeeded()V

    .line 2519
    const-string p1, "text.Length = _saveIndex;"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method protected genMatchUsingAtomTokenType(Lantlr/GrammarAtom;)V
    .locals 2

    .line 2526
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_1

    .line 2527
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v0, :cond_0

    .line 2528
    const-string v0, "(AST)_t,"

    goto :goto_0

    .line 2530
    :cond_0
    const-string v0, "_t,"

    goto :goto_0

    .line 2526
    :cond_1
    const-string v0, ""

    .line 2535
    :goto_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getType()I

    move-result v0

    invoke-direct {p0, v0}, Lantlr/CSharpCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2538
    new-instance v1, Ljava/lang/StringBuffer;

    iget-boolean p1, p1, Lantlr/GrammarAtom;->not:Z

    if-eqz p1, :cond_2

    const-string p1, "matchNot("

    goto :goto_1

    :cond_2
    const-string p1, "match("

    :goto_1
    invoke-direct {v1, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method public genNextToken()V
    .locals 15

    const/4 v0, 0x0

    move v1, v0

    .line 2549
    :goto_0
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v2}, Lantlr/collections/impl/Vector;->size()I

    move-result v2

    const-string v3, "override public IToken nextToken()\t\t\t//throws TokenStreamException"

    const-string v4, ""

    const-string v5, "{"

    const-string v6, "}"

    const/4 v7, 0x1

    if-ge v1, v2, :cond_f

    .line 2550
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v2, v1}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lantlr/RuleSymbol;

    .line 2551
    invoke-virtual {v2}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v8

    if-eqz v8, :cond_e

    iget-object v2, v2, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    const-string v8, "public"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 2587
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    const-string v9, "nextToken"

    invoke-static {v1, v2, v9}, Lantlr/MakeGrammar;->createNextTokenRule(Lantlr/Grammar;Lantlr/collections/impl/Vector;Ljava/lang/String;)Lantlr/RuleBlock;

    move-result-object v1

    .line 2589
    new-instance v2, Lantlr/RuleSymbol;

    const-string v9, "mnextToken"

    invoke-direct {v2, v9}, Lantlr/RuleSymbol;-><init>(Ljava/lang/String;)V

    .line 2590
    invoke-virtual {v2}, Lantlr/RuleSymbol;->setDefined()V

    .line 2591
    invoke-virtual {v2, v1}, Lantlr/RuleSymbol;->setBlock(Lantlr/RuleBlock;)V

    .line 2592
    const-string v9, "private"

    iput-object v9, v2, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    .line 2593
    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9, v2}, Lantlr/Grammar;->define(Lantlr/RuleSymbol;)V

    .line 2595
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v2, v1}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/AlternativeBlock;)Z

    .line 2599
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v2, Lantlr/LexerGrammar;

    iget-boolean v2, v2, Lantlr/LexerGrammar;->filterMode:Z

    if-eqz v2, :cond_0

    .line 2600
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v2, Lantlr/LexerGrammar;

    iget-object v2, v2, Lantlr/LexerGrammar;->filterRule:Ljava/lang/String;

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 2603
    :goto_1
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2604
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2605
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2606
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v3, v7

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2608
    iput v7, p0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 2609
    iput v0, p0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 2610
    const-string v3, "IToken theRetToken = null;"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2611
    const-string v3, "tryAgain:"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2612
    const-string v3, "for (;;)"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2613
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2614
    iget v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v3, v7

    iput v3, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2615
    const-string v3, "IToken _token = null;"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2616
    const-string v3, "int _ttype = Token.INVALID_TYPE;"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2617
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v3, Lantlr/LexerGrammar;

    iget-boolean v3, v3, Lantlr/LexerGrammar;->filterMode:Z

    if-eqz v3, :cond_4

    .line 2618
    const-string v3, "setCommitToPath(false);"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    if-eqz v2, :cond_4

    .line 2621
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-static {v2}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Lantlr/Grammar;->isDefined(Ljava/lang/String;)Z

    move-result v3

    .line 2625
    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    .line 2621
    const-string v10, " does not exist in this lexer"

    const-string v11, "Filter rule "

    if-nez v3, :cond_1

    .line 2622
    iget-object v3, v9, Lantlr/Grammar;->antlrTool:Lantlr/Tool;

    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_2

    .line 2625
    :cond_1
    invoke-static {v2}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v3

    check-cast v3, Lantlr/RuleSymbol;

    .line 2626
    invoke-virtual {v3}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v9

    if-nez v9, :cond_2

    .line 2627
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->antlrTool:Lantlr/Tool;

    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_2

    .line 2629
    :cond_2
    iget-object v3, v3, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2630
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->antlrTool:Lantlr/Tool;

    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, " must be protected"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lantlr/Tool;->error(Ljava/lang/String;)V

    .line 2633
    :cond_3
    :goto_2
    const-string v3, "int _m;"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2634
    const-string v3, "_m = mark();"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2637
    :cond_4
    const-string v3, "resetText();"

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2639
    const-string v8, "try     // for char stream error handling"

    invoke-virtual {p0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2640
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2641
    iget v8, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v8, v7

    iput v8, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2644
    const-string v8, "try     // for lexical error handling"

    invoke-virtual {p0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2645
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2646
    iget v8, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v8, v7

    iput v8, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    move v8, v0

    .line 2649
    :goto_3
    invoke-virtual {v1}, Lantlr/RuleBlock;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v9

    invoke-virtual {v9}, Lantlr/collections/impl/Vector;->size()I

    move-result v9

    if-ge v8, v9, :cond_6

    .line 2650
    invoke-virtual {v1, v8}, Lantlr/RuleBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v9

    .line 2651
    iget-object v10, v9, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v10, v10, v7

    invoke-virtual {v10}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 2653
    iget-object v9, v9, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    check-cast v9, Lantlr/RuleRefElement;

    .line 2654
    iget-object v9, v9, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-static {v9}, Lantlr/CodeGenerator;->decodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2655
    iget-object v10, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v11, Ljava/lang/StringBuffer;

    const-string v12, "public lexical rule "

    invoke-direct {v11, v12}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v11, " is optional (can match \"nothing\")"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Lantlr/Tool;->warning(Ljava/lang/String;)V

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 2660
    :cond_6
    const-string v8, "line.separator"

    invoke-static {v8}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2661
    invoke-virtual {p0, v1, v0}, Lantlr/CSharpCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/CSharpBlockFinishingInfo;

    move-result-object v0

    .line 2664
    new-instance v9, Ljava/lang/StringBuffer;

    const-string v10, "if (cached_LA1==EOF_CHAR) { uponEOF(); returnToken_ = makeToken(Token.EOF_TYPE); }"

    invoke-direct {v9, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, "\t\t\t\t"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2665
    iget-object v10, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v10, Lantlr/LexerGrammar;

    iget-boolean v10, v10, Lantlr/LexerGrammar;->filterMode:Z

    const-string v11, "(false);}"

    if-eqz v10, :cond_8

    .line 2666
    const-string v10, "\t\t\t\t}"

    const-string v12, "\t\t\t\t\tgoto tryAgain;"

    if-nez v2, :cond_7

    .line 2668
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "\t\t\t\telse"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2669
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "\t\t\t\t{"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2670
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "\t\t\t\t\tconsume();"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2671
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2672
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_4

    .line 2675
    :cond_7
    new-instance v13, Ljava/lang/StringBuffer;

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v13, "\t\t\t\t\telse"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v13, "\t\t\t\t\t{"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v14, "\t\t\t\t\tcommit();"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v14, "\t\t\t\t\ttry {m"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v14, "\t\t\t\t\tcatch(RecognitionException e)"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v13, "\t\t\t\t\t\t// catastrophic failure"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v13, "\t\t\t\t\t\treportError(e);"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v13, "\t\t\t\t\t\tconsume();"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v13, "\t\t\t\t\t}"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    .line 2690
    :cond_8
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "else {"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    iget-object v9, p0, Lantlr/CSharpCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2692
    :goto_4
    invoke-direct {p0, v0, v8}, Lantlr/CSharpCodeGenerator;->genBlockFinish(Lantlr/CSharpBlockFinishingInfo;Ljava/lang/String;)V

    .line 2695
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v0, Lantlr/LexerGrammar;

    iget-boolean v0, v0, Lantlr/LexerGrammar;->filterMode:Z

    if-eqz v0, :cond_9

    if-eqz v2, :cond_9

    .line 2696
    const-string v0, "commit();"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2702
    :cond_9
    const-string v0, "if ( null==returnToken_ ) goto tryAgain; // found SKIP token"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2703
    const-string v0, "_ttype = returnToken_.Type;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2704
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v0, Lantlr/LexerGrammar;

    invoke-virtual {v0}, Lantlr/LexerGrammar;->getTestLiterals()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2705
    invoke-direct {p0}, Lantlr/CSharpCodeGenerator;->genLiteralsTest()V

    .line 2709
    :cond_a
    const-string v0, "returnToken_.Type = _ttype;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2710
    const-string v0, "return returnToken_;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2713
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2714
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2715
    const-string v0, "catch (RecognitionException e) {"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2716
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2717
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v0, Lantlr/LexerGrammar;

    iget-boolean v0, v0, Lantlr/LexerGrammar;->filterMode:Z

    const-string v8, "consume();"

    if-eqz v0, :cond_c

    .line 2718
    const-string v0, "if (!getCommitToPath())"

    if-nez v2, :cond_b

    .line 2719
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2720
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2721
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2722
    invoke-virtual {p0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2723
    const-string v0, "goto tryAgain;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2724
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2725
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 2728
    :cond_b
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2729
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2730
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2731
    const-string v0, "rewind(_m);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2732
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2733
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "try {m"

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2734
    const-string v0, "catch(RecognitionException ee) {"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2735
    const-string v0, "\t// horrendous failure: error in filter rule"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2736
    const-string v0, "\treportError(ee);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2737
    const-string v0, "\tconsume();"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2738
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2740
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2741
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2742
    const-string v0, "else"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2745
    :cond_c
    :goto_5
    invoke-virtual {v1}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 2746
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2747
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2748
    const-string v0, "reportError(e);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2749
    invoke-virtual {p0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2750
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2751
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_6

    .line 2755
    :cond_d
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2756
    const-string v0, "throw new TokenStreamRecognitionException(e);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2757
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2759
    :goto_6
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2760
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2763
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2764
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2765
    const-string v0, "catch (CharStreamException cse) {"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2766
    const-string v0, "\tif ( cse is CharStreamIOException ) {"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2767
    const-string v0, "\t\tthrow new TokenStreamIOException(((CharStreamIOException)cse).io);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2768
    const-string v0, "\t}"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2769
    const-string v1, "\telse {"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2770
    const-string v1, "\t\tthrow new TokenStreamException(cse.Message);"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2771
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2772
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2775
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2776
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2779
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2780
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2781
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 2557
    :cond_f
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2558
    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2559
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2560
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2561
    const-string v0, "try"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2562
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2563
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2564
    const-string v0, "uponEOF();"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2565
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2566
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2567
    const-string v0, "catch(CharStreamIOException csioe)"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2568
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2569
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2570
    const-string v0, "throw new TokenStreamIOException(csioe.io);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2571
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2572
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2573
    const-string v0, "catch(CharStreamException cse)"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2574
    invoke-virtual {p0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2575
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2576
    const-string v0, "throw new TokenStreamException(cse.Message);"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2577
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2578
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2579
    const-string v0, "return new CommonToken(Token.EOF_TYPE, \"\");"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2580
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v0, v7

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2581
    invoke-virtual {p0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2582
    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method public genRule(Lantlr/RuleSymbol;ZILantlr/TokenManager;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    const/4 v3, 0x1

    .line 2800
    iput v3, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2801
    iget-boolean v4, v0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    const-string v5, ")"

    if-eqz v4, :cond_0

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuffer;

    const-string v7, "genRule("

    invoke-direct {v6, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2802
    :cond_0
    invoke-virtual {v1}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v4

    if-nez v4, :cond_1

    .line 2803
    iget-object v0, v0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "undefined rule: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/Tool;->error(Ljava/lang/String;)V

    return-void

    .line 2808
    :cond_1
    invoke-virtual {v1}, Lantlr/RuleSymbol;->getBlock()Lantlr/RuleBlock;

    move-result-object v4

    .line 2809
    iput-object v4, v0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    .line 2810
    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lantlr/CSharpCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 2813
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    invoke-virtual {v6}, Ljava/util/Hashtable;->clear()V

    .line 2816
    iget-boolean v6, v0, Lantlr/CSharpCodeGenerator;->genAST:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    .line 2817
    invoke-virtual {v4}, Lantlr/RuleBlock;->getAutoGen()Z

    move-result v8

    if-eqz v8, :cond_2

    move v8, v3

    goto :goto_0

    :cond_2
    move v8, v7

    :goto_0
    iput-boolean v8, v0, Lantlr/CSharpCodeGenerator;->genAST:Z

    .line 2820
    invoke-virtual {v4}, Lantlr/RuleBlock;->getAutoGen()Z

    move-result v8

    iput-boolean v8, v0, Lantlr/CSharpCodeGenerator;->saveText:Z

    .line 2823
    iget-object v8, v1, Lantlr/RuleSymbol;->comment:Ljava/lang/String;

    if-eqz v8, :cond_3

    .line 2824
    iget-object v8, v1, Lantlr/RuleSymbol;->comment:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2829
    :cond_3
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v9, v1, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 2832
    iget-object v8, v4, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    if-eqz v8, :cond_4

    .line 2835
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v10, v4, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    invoke-virtual {v4}, Lantlr/RuleBlock;->getLine()I

    move-result v11

    invoke-virtual {v4}, Lantlr/RuleBlock;->getColumn()I

    move-result v12

    invoke-virtual {v0, v10, v11, v12}, Lantlr/CSharpCodeGenerator;->extractTypeOfAction(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_1

    .line 2838
    :cond_4
    const-string v8, "void "

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2842
    :goto_1
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v10, "("

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2845
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->commonExtraParams:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2846
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->commonExtraParams:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_5

    iget-object v8, v4, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    if-eqz v8, :cond_5

    .line 2847
    const-string v8, ","

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2851
    :cond_5
    iget-object v8, v4, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    const-string v10, ""

    if-eqz v8, :cond_6

    .line 2854
    invoke-virtual {v0, v10}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2855
    iget v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v8, v3

    iput v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2856
    iget-object v8, v4, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2857
    iget v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v8, v3

    iput v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2858
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_2

    .line 2862
    :cond_6
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2866
    :goto_2
    new-instance v5, Ljava/lang/StringBuffer;

    const-string v8, " //throws "

    invoke-direct {v5, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->exceptionThrown:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2867
    iget-object v5, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v5, v5, Lantlr/ParserGrammar;

    if-eqz v5, :cond_7

    .line 2868
    const-string v5, ", TokenStreamException"

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_3

    .line 2870
    :cond_7
    iget-object v5, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v5, v5, Lantlr/LexerGrammar;

    if-eqz v5, :cond_8

    .line 2871
    const-string v5, ", CharStreamException, TokenStreamException"

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2874
    :cond_8
    :goto_3
    iget-object v5, v4, Lantlr/RuleBlock;->throwsSpec:Ljava/lang/String;

    if-eqz v5, :cond_a

    .line 2875
    iget-object v5, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v5, v5, Lantlr/LexerGrammar;

    if-eqz v5, :cond_9

    .line 2876
    iget-object v5, v0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v8, Ljava/lang/StringBuffer;

    const-string v11, "user-defined throws spec not allowed (yet) for lexer rule "

    invoke-direct {v8, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v11, v4, Lantlr/RuleBlock;->ruleName:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_4

    .line 2879
    :cond_9
    new-instance v5, Ljava/lang/StringBuffer;

    const-string v8, ", "

    invoke-direct {v5, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v8, v4, Lantlr/RuleBlock;->throwsSpec:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2883
    :cond_a
    :goto_4
    invoke-virtual {v0, v10}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2884
    const-string v5, "{"

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2885
    iget v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v8, v3

    iput v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2888
    iget-object v8, v4, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    const-string v11, ";"

    if-eqz v8, :cond_b

    .line 2889
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v12, v4, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2892
    :cond_b
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->commonLocalVars:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2894
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v8, v8, Lantlr/Grammar;->traceRules:Z

    const-string v12, "\",_t);"

    const-string v13, "\");"

    if-eqz v8, :cond_e

    .line 2895
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v8, v8, Lantlr/TreeWalkerGrammar;

    const-string v14, "traceIn(\""

    if-eqz v8, :cond_d

    .line 2896
    iget-boolean v8, v0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v8, :cond_c

    .line 2897
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v14}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v14, "\",(AST)_t);"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 2899
    :cond_c
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v14}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 2902
    :cond_d
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v14}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2906
    :cond_e
    :goto_5
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v8, v8, Lantlr/LexerGrammar;

    if-eqz v8, :cond_10

    .line 2909
    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v8

    const-string v14, "mEOF"

    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 2910
    const-string v8, "_ttype = Token.EOF_TYPE;"

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_6

    .line 2912
    :cond_f
    new-instance v8, Ljava/lang/StringBuffer;

    const-string v14, "_ttype = "

    invoke-direct {v8, v14}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2915
    :goto_6
    iput v3, v0, Lantlr/CSharpCodeGenerator;->blockNestingLevel:I

    .line 2916
    iput v7, v0, Lantlr/CSharpCodeGenerator;->saveIndexCreateLevel:I

    .line 2927
    :cond_10
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v8, v8, Lantlr/Grammar;->debuggingOutput:Z

    const-string v14, ",_ttype);"

    const-string v15, ",0);"

    if-eqz v8, :cond_12

    .line 2928
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v8, v8, Lantlr/ParserGrammar;

    const-string v7, "fireEnterRule("

    if-eqz v8, :cond_11

    .line 2929
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_7

    .line 2930
    :cond_11
    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v8, v8, Lantlr/LexerGrammar;

    if-eqz v8, :cond_12

    .line 2931
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2935
    :cond_12
    :goto_7
    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->debuggingOutput:Z

    if-nez v7, :cond_13

    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->traceRules:Z

    if-eqz v7, :cond_14

    .line 2936
    :cond_13
    const-string v7, "try { // debugging"

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2937
    iget v7, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v7, v3

    iput v7, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2941
    :cond_14
    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v7, v7, Lantlr/TreeWalkerGrammar;

    if-eqz v7, :cond_15

    .line 2943
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, "_AST_in = ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, ")_t;"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2945
    :cond_15
    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->buildAST:Z

    if-eqz v7, :cond_16

    .line 2947
    const-string v7, "returnAST = null;"

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2950
    const-string v7, "ASTPair currentAST = new ASTPair();"

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2952
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v8, v0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, "_AST = null;"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2955
    :cond_16
    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 2956
    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 2957
    invoke-virtual {v0, v10}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2960
    invoke-virtual {v4, v10}, Lantlr/RuleBlock;->findExceptionSpec(Ljava/lang/String;)Lantlr/ExceptionSpec;

    move-result-object v7

    if-nez v7, :cond_17

    .line 2963
    invoke-virtual {v4}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v8

    if-eqz v8, :cond_18

    .line 2964
    :cond_17
    const-string v8, "try {      // for error handling"

    invoke-virtual {v0, v8}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 2965
    iget v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v8, v3

    iput v8, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2969
    :cond_18
    iget-object v8, v4, Lantlr/RuleBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v8}, Lantlr/collections/impl/Vector;->size()I

    move-result v8

    if-ne v8, v3, :cond_1b

    const/4 v8, 0x0

    .line 2972
    invoke-virtual {v4, v8}, Lantlr/RuleBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v8

    .line 2973
    iget-object v9, v8, Lantlr/Alternative;->semPred:Ljava/lang/String;

    move/from16 p4, v3

    if-eqz v9, :cond_19

    .line 2975
    iget-object v3, v0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    iget v3, v3, Lantlr/RuleBlock;->line:I

    invoke-virtual {v0, v9, v3}, Lantlr/CSharpCodeGenerator;->genSemPred(Ljava/lang/String;I)V

    .line 2976
    :cond_19
    iget-object v3, v8, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v3, :cond_1a

    .line 2977
    iget-object v3, v0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v9, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v9

    move/from16 v16, v6

    iget-object v6, v8, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v6}, Lantlr/SynPredBlock;->getLine()I

    move-result v6

    move-object/from16 v17, v10

    iget-object v10, v8, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v10}, Lantlr/SynPredBlock;->getColumn()I

    move-result v10

    move-object/from16 v18, v13

    const-string v13, "Syntactic predicate ignored for single alternative"

    invoke-virtual {v3, v13, v9, v6, v10}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_8

    :cond_1a
    move/from16 v16, v6

    move-object/from16 v17, v10

    move-object/from16 v18, v13

    .line 2982
    :goto_8
    invoke-virtual {v0, v8, v4}, Lantlr/CSharpCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V

    goto :goto_9

    :cond_1b
    move/from16 p4, v3

    move/from16 v16, v6

    move-object/from16 v17, v10

    move-object/from16 v18, v13

    .line 2987
    iget-object v3, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v3, v4}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/AlternativeBlock;)Z

    const/4 v8, 0x0

    .line 2989
    invoke-virtual {v0, v4, v8}, Lantlr/CSharpCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/CSharpBlockFinishingInfo;

    move-result-object v3

    .line 2990
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-direct {v0, v3, v6}, Lantlr/CSharpCodeGenerator;->genBlockFinish(Lantlr/CSharpBlockFinishingInfo;Ljava/lang/String;)V

    .line 2994
    :goto_9
    const-string v3, "}"

    if-nez v7, :cond_1c

    invoke-virtual {v4}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v6

    if-eqz v6, :cond_1d

    .line 2996
    :cond_1c
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 2997
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_1d
    if-eqz v7, :cond_1e

    .line 3003
    invoke-direct {v0, v7}, Lantlr/CSharpCodeGenerator;->genErrorHandler(Lantlr/ExceptionSpec;)V

    goto/16 :goto_b

    .line 3005
    :cond_1e
    invoke-virtual {v4}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v6

    if-eqz v6, :cond_22

    .line 3008
    new-instance v6, Ljava/lang/StringBuffer;

    const-string v7, "catch ("

    invoke-direct {v6, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lantlr/CSharpCodeGenerator;->exceptionThrown:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, " ex)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3009
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3010
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v6, v6, 0x1

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3012
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v6, v6, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v6, :cond_1f

    .line 3013
    const-string v6, "if (0 == inputState.guessing)"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3014
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3015
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v6, v6, 0x1

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3017
    :cond_1f
    const-string v6, "reportError(ex);"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3018
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v6, v6, Lantlr/TreeWalkerGrammar;

    if-nez v6, :cond_20

    .line 3021
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v6, v6, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    iget-object v7, v4, Lantlr/RuleBlock;->endNode:Lantlr/RuleEndElement;

    move/from16 v8, p4

    invoke-interface {v6, v8, v7}, Lantlr/LLkGrammarAnalyzer;->FOLLOW(ILantlr/RuleEndElement;)Lantlr/Lookahead;

    move-result-object v6

    .line 3022
    iget-object v6, v6, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->markBitsetForGen(Lantlr/collections/impl/BitSet;)I

    move-result v6

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v6

    .line 3023
    new-instance v7, Ljava/lang/StringBuffer;

    const-string v8, "recover(ex,"

    invoke-direct {v7, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, ");"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    const/4 v8, 0x1

    goto :goto_a

    .line 3028
    :cond_20
    const-string v6, "if (null != _t)"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3029
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3030
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v8, 0x1

    add-int/2addr v6, v8

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3031
    const-string v6, "_t = _t.getNextSibling();"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3032
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v6, v8

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3033
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3035
    :goto_a
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v6, v6, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v6, :cond_21

    .line 3037
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v6, v8

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3039
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3040
    const-string v6, "else"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3041
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3042
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v6, v8

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3043
    const-string v6, "throw ex;"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3044
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v6, v8

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3045
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3048
    :cond_21
    iget v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v6, v8

    iput v6, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3049
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3053
    :cond_22
    :goto_b
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v6, v6, Lantlr/Grammar;->buildAST:Z

    if-eqz v6, :cond_23

    .line 3054
    new-instance v6, Ljava/lang/StringBuffer;

    const-string v7, "returnAST = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, "_AST;"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3058
    :cond_23
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v6, v6, Lantlr/TreeWalkerGrammar;

    if-eqz v6, :cond_24

    .line 3059
    const-string v6, "retTree_ = _t;"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3063
    :cond_24
    invoke-virtual {v4}, Lantlr/RuleBlock;->getTestLiterals()Z

    move-result v6

    if-eqz v6, :cond_26

    .line 3064
    iget-object v6, v1, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    const-string v7, "protected"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_25

    .line 3065
    invoke-direct {v0}, Lantlr/CSharpCodeGenerator;->genLiteralsTestForPartialToken()V

    goto :goto_c

    .line 3068
    :cond_25
    invoke-direct {v0}, Lantlr/CSharpCodeGenerator;->genLiteralsTest()V

    .line 3073
    :cond_26
    :goto_c
    iget-object v6, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v6, v6, Lantlr/LexerGrammar;

    if-eqz v6, :cond_27

    .line 3074
    const-string v6, "if (_createToken && (null == _token) && (_ttype != Token.SKIP))"

    invoke-virtual {v0, v6}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3075
    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3076
    iget v5, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v8, 0x1

    add-int/2addr v5, v8

    iput v5, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3077
    const-string v5, "_token = makeToken(_ttype);"

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3078
    const-string v5, "_token.setText(text.ToString(_begin, text.Length-_begin));"

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3079
    iget v5, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v5, v8

    iput v5, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3080
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3081
    const-string v5, "returnToken_ = _token;"

    invoke-virtual {v0, v5}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3085
    :cond_27
    iget-object v5, v4, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    if-eqz v5, :cond_28

    .line 3086
    new-instance v5, Ljava/lang/StringBuffer;

    const-string v6, "return "

    invoke-direct {v5, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v6, v4, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    invoke-virtual {v4}, Lantlr/RuleBlock;->getLine()I

    move-result v7

    invoke-virtual {v4}, Lantlr/RuleBlock;->getColumn()I

    move-result v4

    invoke-virtual {v0, v6, v7, v4}, Lantlr/CSharpCodeGenerator;->extractIdOfAction(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3089
    :cond_28
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->debuggingOutput:Z

    if-nez v4, :cond_29

    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->traceRules:Z

    if-nez v4, :cond_29

    const/4 v8, 0x1

    goto/16 :goto_f

    .line 3090
    :cond_29
    iget v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v8, 0x1

    sub-int/2addr v4, v8

    iput v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3091
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3092
    const-string v4, "finally"

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3093
    const-string v4, "{ // debugging"

    invoke-virtual {v0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3094
    iget v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/2addr v4, v8

    iput v4, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3097
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v4, :cond_2b

    .line 3098
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/ParserGrammar;

    const-string v5, "fireExitRule("

    if-eqz v4, :cond_2a

    .line 3099
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_d

    .line 3100
    :cond_2a
    iget-object v4, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/LexerGrammar;

    if-eqz v4, :cond_2b

    .line 3101
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3103
    :cond_2b
    :goto_d
    iget-object v2, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->traceRules:Z

    if-eqz v2, :cond_2d

    .line 3104
    iget-object v2, v0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    const-string v4, "traceOut(\""

    if-eqz v2, :cond_2c

    .line 3105
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_e

    .line 3108
    :cond_2c
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    move-object/from16 v2, v18

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3112
    :cond_2d
    :goto_e
    iget v1, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    const/4 v8, 0x1

    sub-int/2addr v1, v8

    iput v1, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3113
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3116
    :goto_f
    iget v1, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    sub-int/2addr v1, v8

    iput v1, v0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3117
    invoke-virtual {v0, v3}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    move-object/from16 v1, v17

    .line 3118
    invoke-virtual {v0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    move/from16 v1, v16

    .line 3121
    iput-boolean v1, v0, Lantlr/CSharpCodeGenerator;->genAST:Z

    return-void
.end method

.method protected genSemPred(Ljava/lang/String;I)V
    .locals 2

    .line 3188
    new-instance v0, Lantlr/ActionTransInfo;

    invoke-direct {v0}, Lantlr/ActionTransInfo;-><init>()V

    .line 3189
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0, p1, p2, v1, v0}, Lantlr/CSharpCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object p1

    .line 3191
    iget-object p2, p0, Lantlr/CSharpCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {p2, p1}, Lantlr/CharFormatter;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 3195
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/ParserGrammar;

    if-nez v0, :cond_0

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_1

    .line 3196
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "fireSemanticPredicateEvaluated(antlr.debug.SemanticPredicateEvent.VALIDATING,"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->addSemPred(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3198
    :cond_1
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "if (!("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "))"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3199
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "  throw new SemanticException(\""

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "\");"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected genSemPredMap()V
    .locals 3

    .line 3205
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 3206
    const-string v1, "private string[] _semPredNames = {"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3207
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3208
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3209
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 3210
    :cond_0
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3211
    const-string v0, "};"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected genSynPred(Lantlr/SynPredBlock;Ljava/lang/String;)V
    .locals 6

    .line 3214
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    const-string v1, ")"

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "gen=>("

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3217
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "bool synPredMatched"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, " = false;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3219
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_1

    .line 3220
    const-string v0, "if (_t==null) _t=ASTNULL;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3223
    :cond_1
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "if ("

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3224
    const-string p2, "{"

    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3225
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3228
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_2

    .line 3229
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "AST __t"

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, " = _t;"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 3232
    :cond_2
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "int _m"

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, " = mark();"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3236
    :goto_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "synPredMatched"

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v4, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v4, " = true;"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3237
    const-string v0, "inputState.guessing++;"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3240
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/ParserGrammar;

    if-nez v0, :cond_3

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_4

    .line 3242
    :cond_3
    const-string v0, "fireSyntacticPredicateStarted();"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3245
    :cond_4
    iget v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    .line 3246
    const-string v0, "try {"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3247
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3248
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->gen(Lantlr/AlternativeBlock;)V

    .line 3249
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3251
    const-string v0, "}"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3254
    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "catch ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lantlr/CSharpCodeGenerator;->exceptionThrown:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3255
    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3256
    iget v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3257
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3259
    iget v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3260
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3263
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_5

    .line 3264
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "_t = __t"

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 3267
    :cond_5
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "rewind(_m"

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ");"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3270
    :goto_1
    const-string v2, "inputState.guessing--;"

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3273
    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/ParserGrammar;

    if-nez v2, :cond_6

    iget-object v2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    if-eqz v2, :cond_7

    .line 3275
    :cond_6
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "if (synPredMatched"

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3276
    const-string v1, "  fireSyntacticPredicateSucceeded();"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3277
    const-string v1, "else"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3278
    const-string v1, "  fireSyntacticPredicateFailed();"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3281
    :cond_7
    iget v1, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->syntacticPredLevel:I

    .line 3282
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3285
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3288
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "if ( synPredMatched"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " )"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3289
    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected genTokenDefinitions(Lantlr/TokenManager;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3380
    invoke-interface {p1}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object v0

    .line 3383
    const-string v1, "public const int EOF = 1;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3384
    const-string v1, "public const int NULL_TREE_LOOKAHEAD = 3;"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    const/4 v1, 0x4

    .line 3386
    :goto_0
    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 3387
    invoke-virtual {v0, v1}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4

    .line 3389
    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v4, ";"

    const-string v5, "public const int "

    const-string v6, " = "

    if-eqz v3, :cond_3

    .line 3391
    invoke-interface {p1, v2}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v3

    check-cast v3, Lantlr/StringLiteralSymbol;

    if-nez v3, :cond_0

    .line 3393
    iget-object v3, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v4, Ljava/lang/StringBuffer;

    const-string v5, "String literal "

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, " not in symbol table"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 3395
    :cond_0
    iget-object v7, v3, Lantlr/StringLiteralSymbol;->label:Ljava/lang/String;

    if-eqz v7, :cond_1

    .line 3396
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Lantlr/StringLiteralSymbol;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 3399
    :cond_1
    invoke-direct {p0, v2}, Lantlr/CSharpCodeGenerator;->mangleLiteral(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 3402
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3404
    iput-object v7, v3, Lantlr/StringLiteralSymbol;->label:Ljava/lang/String;

    goto :goto_1

    .line 3407
    :cond_2
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, "// "

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 3411
    :cond_3
    const-string v3, "<"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 3412
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 3416
    :cond_5
    const-string p1, ""

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method public genTokenStrings()V
    .locals 7

    .line 3302
    const-string v0, ""

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3303
    const-string v1, "public static readonly string[] tokenNames_ = new string[] {"

    invoke-virtual {p0, v1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3304
    iget v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3308
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v1}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object v1

    const/4 v2, 0x0

    .line 3309
    :goto_0
    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 3311
    invoke-virtual {v1, v2}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3312
    const-string v4, "<"

    if-nez v3, :cond_0

    .line 3314
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v5, ">"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3316
    :cond_0
    const-string v5, "\""

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 3317
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v4, v3}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 3318
    invoke-virtual {v4}, Lantlr/TokenSymbol;->getParaphrase()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 3319
    invoke-virtual {v4}, Lantlr/TokenSymbol;->getParaphrase()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 3322
    :cond_1
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 3323
    invoke-static {v3, v5, v5}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3325
    :cond_2
    :goto_1
    iget-object v4, p0, Lantlr/CSharpCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {v4, v3}, Lantlr/CharFormatter;->literalString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->print(Ljava/lang/String;)V

    .line 3326
    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-eq v2, v3, :cond_3

    .line 3327
    const-string v3, ","

    invoke-virtual {p0, v3}, Lantlr/CSharpCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3329
    :cond_3
    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->_println(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3333
    :cond_4
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3334
    const-string v0, "};"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected genTokenTypes(Lantlr/TokenManager;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3341
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-interface {p1}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget-object v1, Lantlr/CSharpCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->setupOutput(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 3343
    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3346
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->genHeader()V

    .line 3348
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3351
    sget-object v0, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz v0, :cond_0

    .line 3352
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {v0, v1}, Lantlr/CSharpNameSpace;->emitDeclarations(Ljava/io/PrintWriter;)V

    .line 3353
    :cond_0
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3357
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "public class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget-object v1, Lantlr/CSharpCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3359
    const-string v0, "{"

    invoke-virtual {p0, v0}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3360
    iget v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3362
    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->genTokenDefinitions(Lantlr/TokenManager;)V

    .line 3365
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3366
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->println(Ljava/lang/String;)V

    .line 3368
    iget p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/CSharpCodeGenerator;->tabs:I

    .line 3370
    sget-object p1, Lantlr/CSharpCodeGenerator;->nameSpace:Lantlr/CSharpNameSpace;

    if-eqz p1, :cond_1

    .line 3371
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1, v0}, Lantlr/CSharpNameSpace;->emitClosures(Ljava/io/PrintWriter;)V

    .line 3374
    :cond_1
    iget-object p1, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    const/4 p1, 0x0

    .line 3375
    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    .line 3376
    invoke-virtual {p0}, Lantlr/CSharpCodeGenerator;->exitIfError()V

    return-void
.end method

.method public getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 3472
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "astFactory.create("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_0

    .line 3475
    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->getASTCreateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3477
    :cond_0
    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v1

    const-string v2, ") "

    const-string v3, "("

    if-eqz v1, :cond_2

    .line 3485
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object p0, p0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 3486
    invoke-virtual {p0}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v4

    if-ne v1, v4, :cond_1

    if-eqz p0, :cond_3

    .line 3488
    invoke-virtual {p0}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 3489
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3487
    :cond_1
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, ") astFactory.create("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p2, ", \""

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, "\")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3491
    :cond_2
    iget-boolean p1, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz p1, :cond_3

    .line 3492
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method public getASTCreateString(Lantlr/collections/impl/Vector;)Ljava/lang/String;
    .locals 3

    .line 3453
    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 3454
    const-string p0, ""

    return-object p0

    .line 3456
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 3457
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v1, ") astFactory.make("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p0, 0x0

    .line 3459
    invoke-virtual {p1, p0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const/4 p0, 0x1

    .line 3460
    :goto_0
    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge p0, v1, :cond_1

    .line 3461
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, ", "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 3463
    :cond_1
    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3464
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getASTCreateString(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-nez p1, :cond_0

    .line 3529
    const-string p1, ""

    .line 3531
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "astFactory.create("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2c

    .line 3537
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    .line 3539
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    .line 3540
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 3541
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-object p1, v3

    .line 3549
    :cond_1
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v1, p1}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object p1

    .line 3550
    const-string v1, ") "

    const-string v2, "("

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 3551
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3552
    :cond_2
    iget-boolean p1, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz p1, :cond_3

    .line 3553
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method protected getBitsetName(I)Ljava/lang/String;
    .locals 1

    .line 969
    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "tokenSet_"

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, "_"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getLookaheadTestExpression(Lantlr/Alternative;I)Ljava/lang/String;
    .locals 2

    .line 3589
    iget v0, p1, Lantlr/Alternative;->lookaheadDepth:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 3593
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v0, v0, Lantlr/Grammar;->maxk:I

    :cond_0
    if-nez p2, :cond_1

    .line 3599
    const-string p0, "( true )"

    return-object p0

    .line 3601
    :cond_1
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v1, "("

    invoke-direct {p2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    invoke-virtual {p0, p1, v0}, Lantlr/CSharpCodeGenerator;->getLookaheadTestExpression([Lantlr/Lookahead;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getLookaheadTestExpression([Lantlr/Lookahead;I)Ljava/lang/String;
    .locals 4

    .line 3559
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 3562
    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    if-gt v1, p2, :cond_2

    .line 3564
    aget-object v3, p1, v1

    iget-object v3, v3, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    if-nez v2, :cond_0

    .line 3566
    const-string v2, ") && ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3573
    :cond_0
    aget-object v2, p1, v1

    invoke-virtual {v2}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3574
    const-string v2, "true"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 3576
    :cond_1
    invoke-virtual {p0, v1, v3}, Lantlr/CSharpCodeGenerator;->getLookaheadTestTerm(ILantlr/collections/impl/BitSet;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    goto :goto_0

    .line 3579
    :cond_2
    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3581
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getLookaheadTestTerm(ILantlr/collections/impl/BitSet;)Ljava/lang/String;
    .locals 4

    .line 3614
    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object v0

    .line 3617
    invoke-virtual {p2}, Lantlr/collections/impl/BitSet;->toArray()[I

    move-result-object v1

    .line 3618
    invoke-static {v1}, Lantlr/CSharpCodeGenerator;->elementsAreRange([I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3619
    invoke-virtual {p0, p1, v1}, Lantlr/CSharpCodeGenerator;->getRangeExpression(I[I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3624
    :cond_0
    invoke-virtual {p2}, Lantlr/collections/impl/BitSet;->degree()I

    move-result p1

    if-nez p1, :cond_1

    .line 3626
    const-string p0, "true"

    return-object p0

    .line 3629
    :cond_1
    iget v2, p0, Lantlr/CSharpCodeGenerator;->bitsetTestThreshold:I

    if-lt p1, v2, :cond_2

    .line 3630
    invoke-virtual {p0, p2}, Lantlr/CSharpCodeGenerator;->markBitsetForGen(Lantlr/collections/impl/BitSet;)I

    move-result p1

    .line 3631
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, p1}, Lantlr/CSharpCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ".member("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3635
    :cond_2
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 p2, 0x0

    .line 3636
    :goto_0
    array-length v2, v1

    if-ge p2, v2, :cond_4

    .line 3638
    aget v2, v1, p2

    invoke-direct {p0, v2}, Lantlr/CSharpCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v2

    if-lez p2, :cond_3

    .line 3641
    const-string v3, "||"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3642
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3643
    const-string v3, "=="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3644
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 3646
    :cond_4
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getRangeExpression(I[I)Ljava/lang/String;
    .locals 3

    .line 3655
    invoke-static {p2}, Lantlr/CSharpCodeGenerator;->elementsAreRange([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3656
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "getRangeExpression called with non-range"

    invoke-virtual {v0, v1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 3658
    aget v0, p2, v0

    .line 3659
    array-length v1, p2

    add-int/lit8 v1, v1, -0x1

    aget p2, p2, v1

    .line 3661
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, " >= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-direct {p0, v0}, Lantlr/CSharpCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " && "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-direct {p0, p1}, Lantlr/CSharpCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " <= "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-direct {p0, p2}, Lantlr/CSharpCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenTypesClassName()Ljava/lang/String;
    .locals 2

    .line 4064
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object p0, p0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    .line 4065
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-interface {p0}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    sget-object v1, Lantlr/CSharpCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method protected lookaheadIsEmpty(Lantlr/Alternative;I)Z
    .locals 3

    .line 3707
    iget v0, p1, Lantlr/Alternative;->lookaheadDepth:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 3709
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget v0, p0, Lantlr/Grammar;->maxk:I

    :cond_0
    const/4 p0, 0x1

    move v1, p0

    :goto_0
    if-gt v1, v0, :cond_2

    if-gt v1, p2, :cond_2

    .line 3712
    iget-object v2, p1, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v2, v2, v1

    iget-object v2, v2, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    .line 3713
    invoke-virtual {v2}, Lantlr/collections/impl/BitSet;->degree()I

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return p0
.end method

.method public mapTreeId(Ljava/lang/String;Lantlr/ActionTransInfo;)Ljava/lang/String;
    .locals 6

    .line 3764
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    if-nez v0, :cond_0

    return-object p1

    .line 3768
    :cond_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    const-string v1, "_in"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3770
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 3775
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v4, 0x3

    if-le v0, v4, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v4

    if-ne v0, v5, :cond_1

    .line 3778
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    move v3, v2

    .line 3785
    :cond_2
    :goto_0
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v0

    const-string v4, "_AST"

    if-ge v2, v0, :cond_4

    .line 3787
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v0, v2}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lantlr/AlternativeElement;

    .line 3788
    invoke-virtual {v0}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez v3, :cond_b

    .line 3790
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3797
    :cond_4
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 3800
    sget-object p2, Lantlr/CSharpCodeGenerator;->NONUNIQUE:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v4, " in rule "

    const-string v5, "Ambiguous reference to AST element "

    if-ne v0, p2, :cond_5

    .line 3803
    iget-object p2, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lantlr/Tool;->error(Ljava/lang/String;)V

    return-object v2

    .line 3807
    :cond_5
    iget-object p2, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p2}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 3813
    iget-object p2, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lantlr/Tool;->error(Ljava/lang/String;)V

    return-object v2

    :cond_6
    if-eqz v3, :cond_7

    .line 3819
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    return-object v0

    .line 3825
    :cond_8
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 3827
    new-instance p0, Ljava/lang/StringBuffer;

    if-eqz v3, :cond_9

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, "_AST_in"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    goto :goto_1

    :cond_9
    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_a

    if-nez v3, :cond_a

    .line 3830
    iput-object p0, p2, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    :cond_a
    return-object p0

    :cond_b
    return-object p1
.end method

.method protected processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;
    .locals 3

    .line 3889
    const-string v0, "Error reading action:"

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_4

    .line 3894
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    if-eqz v1, :cond_2

    .line 3898
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v1, v1, Lantlr/Grammar;->buildAST:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    const/16 v1, 0x23

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ne v1, v2, :cond_3

    :cond_0
    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/TreeWalkerGrammar;

    if-nez v1, :cond_3

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-nez v1, :cond_1

    iget-object v1, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/ParserGrammar;

    if-eqz v1, :cond_2

    :cond_1
    const/16 v1, 0x24

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ne v1, v2, :cond_3

    :cond_2
    return-object p1

    .line 3905
    :cond_3
    new-instance v1, Lantlr/actions/csharp/ActionLexer;

    invoke-direct {v1, p1, p3, p0, p4}, Lantlr/actions/csharp/ActionLexer;-><init>(Ljava/lang/String;Lantlr/RuleBlock;Lantlr/CodeGenerator;Lantlr/ActionTransInfo;)V

    .line 3907
    invoke-virtual {v1, p2}, Lantlr/actions/csharp/ActionLexer;->setLineOffset(I)V

    .line 3908
    iget-object p2, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {p2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lantlr/actions/csharp/ActionLexer;->setFilename(Ljava/lang/String;)V

    .line 3909
    iget-object p2, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    invoke-virtual {v1, p2}, Lantlr/actions/csharp/ActionLexer;->setTool(Lantlr/Tool;)V

    const/4 p2, 0x1

    .line 3912
    :try_start_0
    invoke-virtual {v1, p2}, Lantlr/actions/csharp/ActionLexer;->mACTION(Z)V

    .line 3913
    invoke-virtual {v1}, Lantlr/actions/csharp/ActionLexer;->getTokenObject()Lantlr/Token;

    move-result-object p2

    invoke-virtual {p2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lantlr/TokenStreamException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 3926
    :catch_0
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    return-object p1

    .line 3922
    :catch_1
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    return-object p1

    :catch_2
    move-exception p0

    .line 3918
    invoke-virtual {v1, p0}, Lantlr/actions/csharp/ActionLexer;->reportError(Lantlr/RecognitionException;)V

    return-object p1

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public processStringForASTConstructor(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3434
    iget-boolean v0, p0, Lantlr/CSharpCodeGenerator;->usingCustomAST:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-nez v0, :cond_0

    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/ParserGrammar;

    if-eqz v0, :cond_1

    :cond_0
    iget-object p0, p0, Lantlr/CSharpCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object p0, p0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {p0, p1}, Lantlr/TokenManager;->tokenDefined(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 3440
    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "(AST)"

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1
.end method

.method public setupOutput(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4036
    iget-object v0, p0, Lantlr/CSharpCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, ".cs"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lantlr/Tool;->openOutputFile(Ljava/lang/String;)Ljava/io/PrintWriter;

    move-result-object p1

    iput-object p1, p0, Lantlr/CSharpCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    return-void
.end method

.method public split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 4079
    new-instance p0, Ljava/util/StringTokenizer;

    invoke-direct {p0, p1, p2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 4080
    invoke-virtual {p0}, Ljava/util/StringTokenizer;->countTokens()I

    move-result p1

    .line 4081
    new-array p1, p1, [Ljava/lang/String;

    const/4 p2, 0x0

    .line 4084
    :goto_0
    invoke-virtual {p0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4086
    invoke-virtual {p0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method
