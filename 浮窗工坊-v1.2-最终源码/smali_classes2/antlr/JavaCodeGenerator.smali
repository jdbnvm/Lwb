.class public Lantlr/JavaCodeGenerator;
.super Lantlr/CodeGenerator;
.source "JavaCodeGenerator.java"


# static fields
.field public static final CONTINUE_LAST_MAPPING:I = -0x378

.field protected static final NONUNIQUE:Ljava/lang/String;

.field public static final NO_MAPPING:I = -0x3e7

.field public static final caseSizeThreshold:I = 0x7f


# instance fields
.field astVarNumber:I

.field commonExtraArgs:Ljava/lang/String;

.field commonExtraParams:Ljava/lang/String;

.field commonLocalVars:Ljava/lang/String;

.field currentASTResult:Ljava/lang/String;

.field currentRule:Lantlr/RuleBlock;

.field declaredASTVariables:Ljava/util/Hashtable;

.field private defaultLine:I

.field exceptionThrown:Ljava/lang/String;

.field protected genAST:Z

.field labeledElementASTType:Ljava/lang/String;

.field labeledElementInit:Ljava/lang/String;

.field labeledElementType:Ljava/lang/String;

.field lt1Value:Ljava/lang/String;

.field private printWriterManager:Lantlr/JavaCodeGeneratorPrintWriterManager;

.field protected saveText:Z

.field private semPreds:Lantlr/collections/impl/Vector;

.field protected syntacticPredLevel:I

.field throwNoViable:Ljava/lang/String;

.field treeVariableMap:Ljava/util/Hashtable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 73
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    sput-object v0, Lantlr/JavaCodeGenerator;->NONUNIQUE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 84
    invoke-direct {p0}, Lantlr/CodeGenerator;-><init>()V

    const/16 v0, -0x3e7

    .line 30
    iput v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    .line 35
    iput-boolean v0, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    .line 38
    iput-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 62
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    .line 67
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lantlr/JavaCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    const/4 v0, 0x1

    .line 70
    iput v0, p0, Lantlr/JavaCodeGenerator;->astVarNumber:I

    .line 85
    new-instance v0, Lantlr/JavaCharFormatter;

    invoke-direct {v0}, Lantlr/JavaCharFormatter;-><init>()V

    iput-object v0, p0, Lantlr/JavaCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    return-void
.end method

.method private GenRuleInvocation(Lantlr/RuleRefElement;)V
    .locals 9

    const-string v0, "Rule \'"

    const-string v1, "Arguments of rule reference \'"

    const-string v2, "Missing parameters on reference to rule "

    .line 2880
    iget v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2882
    :try_start_0
    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v4

    iput v4, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2884
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v5

    invoke-interface {v4, v5}, Lantlr/JavaCodeGeneratorPrintWriterManager;->startSingleSourceLineMapping(I)V

    .line 2885
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v5, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2886
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v4

    invoke-interface {v4}, Lantlr/JavaCodeGeneratorPrintWriterManager;->endMapping()V

    .line 2889
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/LexerGrammar;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, ","

    if-eqz v4, :cond_2

    .line 2891
    :try_start_1
    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 2892
    const-string v4, "true"

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_0

    .line 2895
    :cond_0
    const-string v4, "false"

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2897
    :goto_0
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    if-eqz v4, :cond_2

    .line 2898
    :cond_1
    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2903
    :cond_2
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2904
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    if-eqz v4, :cond_3

    .line 2905
    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2909
    :cond_3
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v4

    check-cast v4, Lantlr/RuleSymbol;

    .line 2910
    iget-object v5, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    if-eqz v5, :cond_6

    .line 2912
    new-instance v2, Lantlr/ActionTransInfo;

    invoke-direct {v2}, Lantlr/ActionTransInfo;-><init>()V

    .line 2913
    iget-object v5, p1, Lantlr/RuleRefElement;->args:Ljava/lang/String;

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v7, 0x0

    invoke-virtual {p0, v5, v7, v6, v2}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v5

    .line 2914
    iget-boolean v6, v2, Lantlr/ActionTransInfo;->assignToRoot:Z

    if-nez v6, :cond_4

    iget-object v2, v2, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    if-eqz v2, :cond_5

    .line 2915
    :cond_4
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v6, "\' cannot set or ref #"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v6}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v6}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v7

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result v8

    invoke-virtual {v2, v1, v6, v7, v8}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    .line 2918
    :cond_5
    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2921
    iget-object v1, v4, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v1, v1, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    if-nez v1, :cond_7

    .line 2922
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, "\' accepts no arguments"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v1, v0, v2, v4, p1}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_1

    .line 2928
    :cond_6
    iget-object v0, v4, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 2929
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v0, v1, v2, v4, p1}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 2932
    :cond_7
    :goto_1
    const-string p1, ");"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2935
    iget-object p1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p1, p1, Lantlr/TreeWalkerGrammar;

    if-eqz p1, :cond_8

    .line 2936
    const-string p1, "_t = _retTree;"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2939
    :cond_8
    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method private genBitSet(Lantlr/collections/impl/BitSet;I)V
    .locals 7

    const-string v0, "\tlong[] data = { "

    const-string v1, "\tlong[] data = new long["

    const-string v2, "private static final long[] mk"

    .line 1453
    iget v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v4, -0x3e7

    .line 1455
    :try_start_0
    iput v4, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1457
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, "() {"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1460
    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->lengthInLongWords()I

    move-result v2

    const/16 v4, 0x8

    if-ge v2, v4, :cond_0

    .line 1462
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->toStringOfWords()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "};"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 1466
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "];"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1467
    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->toPackedArray()[J

    move-result-object p1

    const/4 v0, 0x0

    .line 1468
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_4

    .line 1469
    aget-wide v1, p1, v0

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    if-nez v4, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v4, v0, 0x1

    .line 1474
    array-length v5, p1

    if-eq v4, v5, :cond_3

    aget-wide v5, p1, v4

    cmp-long v1, v1, v5

    if-nez v1, :cond_3

    .line 1483
    :goto_1
    array-length v1, p1

    if-ge v4, v1, :cond_2

    aget-wide v1, p1, v4

    aget-wide v5, p1, v0

    cmp-long v1, v1, v5

    if-nez v1, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1488
    :cond_2
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "\tfor (int i = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "; i<="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    add-int/lit8 v2, v4, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "; i++) { data[i]="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    aget-wide v5, p1, v0

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "L; }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 1476
    :cond_3
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "\tdata["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "]="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    aget-wide v5, p1, v0

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "L;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    :goto_2
    move v0, v4

    goto/16 :goto_0

    .line 1495
    :cond_4
    :goto_3
    const-string p1, "\treturn data;"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1496
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1498
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "public static final BitSet "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " = new BitSet("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "mk"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, "()"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, ");"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1504
    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method private genBlockFinish(Lantlr/JavaBlockFinishingInfo;Ljava/lang/String;I)V
    .locals 1

    .line 1515
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1517
    :try_start_0
    iput p3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1518
    iget-boolean p3, p1, Lantlr/JavaBlockFinishingInfo;->needAnErrorClause:Z

    if-eqz p3, :cond_2

    iget-boolean p3, p1, Lantlr/JavaBlockFinishingInfo;->generatedAnIf:Z

    if-nez p3, :cond_0

    iget-boolean p3, p1, Lantlr/JavaBlockFinishingInfo;->generatedSwitch:Z

    if-eqz p3, :cond_2

    .line 1520
    :cond_0
    iget-boolean p3, p1, Lantlr/JavaBlockFinishingInfo;->generatedAnIf:Z

    if-eqz p3, :cond_1

    .line 1521
    const-string p3, "else {"

    invoke-virtual {p0, p3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 1524
    :cond_1
    const-string p3, "{"

    invoke-virtual {p0, p3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1526
    :goto_0
    iget p3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1527
    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1528
    iget p2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1529
    const-string p2, "}"

    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1532
    :cond_2
    iget-object p2, p1, Lantlr/JavaBlockFinishingInfo;->postscript:Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 1533
    iget-object p1, p1, Lantlr/JavaBlockFinishingInfo;->postscript:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1536
    :cond_3
    iput v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method private genElementAST(Lantlr/AlternativeElement;)V
    .locals 14

    const-string v0, "astFactory.makeASTRoot(currentAST, "

    const-string v1, "astFactory.addASTChild(currentAST, "

    .line 2008
    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2010
    :try_start_0
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLine()I

    move-result v3

    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2013
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v3, v3, Lantlr/TreeWalkerGrammar;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "_in = "

    const-string v5, " "

    const-string v6, "_AST"

    const/4 v7, 0x1

    const-string v8, ";"

    const-string v9, "tmp"

    if-eqz v3, :cond_0

    :try_start_1
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->buildAST:Z

    if-nez v3, :cond_0

    .line 2018
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    .line 2019
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 2021
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lantlr/JavaCodeGenerator;->astVarNumber:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2022
    iget v3, p0, Lantlr/JavaCodeGenerator;->astVarNumber:I

    add-int/2addr v3, v7

    iput v3, p0, Lantlr/JavaCodeGenerator;->astVarNumber:I

    .line 2024
    invoke-direct {p0, p1, v1}, Lantlr/JavaCodeGenerator;->mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V

    .line 2026
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 2031
    :cond_0
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->buildAST:Z

    if-eqz v3, :cond_e

    iget v3, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v3, :cond_e

    .line 2032
    iget-boolean v3, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    const/4 v10, 0x3

    if-eqz v3, :cond_2

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getAutoGenType()I

    move-result v3

    if-eq v3, v10, :cond_2

    :cond_1
    move v3, v7

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 2043
    :goto_0
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getAutoGenType()I

    move-result v11

    if-eq v11, v10, :cond_3

    instance-of v10, p1, Lantlr/TokenRefElement;

    if-eqz v10, :cond_3

    move v3, v7

    .line 2049
    :cond_3
    iget-object v10, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v10, v10, Lantlr/Grammar;->hasSyntacticPredicate:Z

    .line 2056
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_4

    .line 2057
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v9

    .line 2058
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    .line 2061
    :cond_4
    iget-object v10, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 2063
    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v9, p0, Lantlr/JavaCodeGenerator;->astVarNumber:I

    invoke-virtual {v11, v9}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2065
    iget v11, p0, Lantlr/JavaCodeGenerator;->astVarNumber:I

    add-int/2addr v11, v7

    iput v11, p0, Lantlr/JavaCodeGenerator;->astVarNumber:I

    move-object v13, v10

    move-object v10, v9

    move-object v9, v13

    :goto_1
    if-eqz v3, :cond_7

    .line 2071
    instance-of v11, p1, Lantlr/GrammarAtom;

    if-eqz v11, :cond_6

    .line 2072
    move-object v11, p1

    check-cast v11, Lantlr/GrammarAtom;

    .line 2073
    invoke-virtual {v11}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_5

    .line 2074
    invoke-virtual {v11}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, p1, v10, v11}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2078
    :cond_5
    iget-object v11, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p0, p1, v10, v11}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2083
    :cond_6
    iget-object v11, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p0, p1, v10, v11}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    .line 2089
    :cond_7
    :goto_2
    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2092
    invoke-direct {p0, p1, v6}, Lantlr/JavaCodeGenerator;->mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V

    .line 2093
    iget-object v10, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v10, v10, Lantlr/TreeWalkerGrammar;

    if-eqz v10, :cond_8

    .line 2095
    new-instance v10, Ljava/lang/StringBuffer;

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v11, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v10, "_in = null;"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2106
    :cond_8
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v10, " = "

    if-eqz v5, :cond_a

    .line 2107
    :try_start_2
    instance-of v5, p1, Lantlr/GrammarAtom;

    if-eqz v5, :cond_9

    .line 2108
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    move-object v11, p1

    check-cast v11, Lantlr/GrammarAtom;

    invoke-virtual {p0, v11, v9}, Lantlr/JavaCodeGenerator;->getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_3

    .line 2111
    :cond_9
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {p0, v9}, Lantlr/JavaCodeGenerator;->getASTCreateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2116
    :cond_a
    :goto_3
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_c

    if-eqz v3, :cond_c

    .line 2117
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 2118
    instance-of v5, p1, Lantlr/GrammarAtom;

    if-eqz v5, :cond_b

    .line 2119
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    move-object v9, p1

    check-cast v9, Lantlr/GrammarAtom;

    invoke-virtual {p0, v9, v3}, Lantlr/JavaCodeGenerator;->getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_4

    .line 2122
    :cond_b
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->getASTCreateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2125
    :goto_4
    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v5, v5, Lantlr/TreeWalkerGrammar;

    if-eqz v5, :cond_c

    .line 2127
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2131
    :cond_c
    iget-boolean v3, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    if-eqz v3, :cond_e

    .line 2132
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getAutoGenType()I

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v3, ");"

    if-eq p1, v7, :cond_d

    const/4 v1, 0x2

    if-ne p1, v1, :cond_e

    .line 2137
    :try_start_3
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 2134
    :cond_d
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2149
    :cond_e
    :goto_5
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method private genErrorCatchForElement(Lantlr/AlternativeElement;)V
    .locals 3

    .line 2157
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2158
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    .line 2159
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-eqz v1, :cond_0

    .line 2160
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    invoke-static {v0}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2162
    :cond_0
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1, v0}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v0

    check-cast v0, Lantlr/RuleSymbol;

    if-nez v0, :cond_1

    .line 2164
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v2, "Enclosing rule not found!"

    invoke-virtual {v1, v2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 2166
    :cond_1
    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/RuleBlock;->findExceptionSpec(Ljava/lang/String;)Lantlr/ExceptionSpec;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2168
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2169
    const-string v1, "}"

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLine()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 2170
    invoke-direct {p0, v0}, Lantlr/JavaCodeGenerator;->genErrorHandler(Lantlr/ExceptionSpec;)V

    :cond_2
    return-void
.end method

.method private genErrorHandler(Lantlr/ExceptionSpec;)V
    .locals 7

    const/4 v0, 0x0

    .line 2177
    :goto_0
    iget-object v1, p1, Lantlr/ExceptionSpec;->handlers:Lantlr/collections/impl/Vector;

    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 2178
    iget-object v1, p1, Lantlr/ExceptionSpec;->handlers:Lantlr/collections/impl/Vector;

    invoke-virtual {v1, v0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/ExceptionHandler;

    .line 2179
    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2181
    :try_start_0
    iget-object v3, v1, Lantlr/ExceptionHandler;->action:Lantlr/Token;

    invoke-virtual {v3}, Lantlr/Token;->getLine()I

    move-result v3

    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2183
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "catch ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget-object v4, v1, Lantlr/ExceptionHandler;->exceptionTypeAndName:Lantlr/Token;

    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v4, ") {"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lantlr/ExceptionHandler;->exceptionTypeAndName:Lantlr/Token;

    invoke-virtual {v4}, Lantlr/Token;->getLine()I

    move-result v4

    invoke-virtual {p0, v3, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 2184
    iget v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2185
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v3, :cond_0

    .line 2186
    const-string v3, "if (inputState.guessing==0) {"

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2187
    iget v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2191
    :cond_0
    new-instance v3, Lantlr/ActionTransInfo;

    invoke-direct {v3}, Lantlr/ActionTransInfo;-><init>()V

    .line 2192
    iget-object v4, v1, Lantlr/ExceptionHandler;->action:Lantlr/Token;

    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lantlr/ExceptionHandler;->action:Lantlr/Token;

    invoke-virtual {v5}, Lantlr/Token;->getLine()I

    move-result v5

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0, v4, v5, v6, v3}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->printAction(Ljava/lang/String;)V

    .line 2198
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->hasSyntacticPredicate:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "}"

    if-eqz v3, :cond_1

    .line 2199
    :try_start_1
    iget v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2200
    const-string v3, "} else {"

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2201
    iget v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2203
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "throw "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget-object v1, v1, Lantlr/ExceptionHandler;->exceptionTypeAndName:Lantlr/Token;

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->extractIdOfAction(Lantlr/Token;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, ";"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2208
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2209
    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2212
    :cond_1
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2213
    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2215
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception p1

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1

    :cond_2
    return-void
.end method

.method private genErrorTryForElement(Lantlr/AlternativeElement;)V
    .locals 3

    .line 2222
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2223
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    .line 2224
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-eqz v1, :cond_0

    .line 2225
    iget-object v0, p1, Lantlr/AlternativeElement;->enclosingRuleName:Ljava/lang/String;

    invoke-static {v0}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2227
    :cond_0
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1, v0}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v0

    check-cast v0, Lantlr/RuleSymbol;

    if-nez v0, :cond_1

    .line 2229
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v2, "Enclosing rule not found!"

    invoke-virtual {v1, v2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 2231
    :cond_1
    iget-object v0, v0, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/RuleBlock;->findExceptionSpec(Ljava/lang/String;)Lantlr/ExceptionSpec;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2233
    const-string v0, "try { // for error handling"

    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLine()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 2234
    iget p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    :cond_2
    return-void
.end method

.method private genLiteralsTest()V
    .locals 1

    .line 2267
    const-string v0, "_ttype = testLiteralsTable(_ttype);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method private genLiteralsTestForPartialToken()V
    .locals 1

    .line 2271
    const-string v0, "_ttype = testLiteralsTable(new String(text.getBuffer(),_begin,text.length()-_begin),_ttype);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method private getValueString(I)Ljava/lang/String;
    .locals 3

    .line 3422
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_0

    .line 3423
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {p0, p1}, Lantlr/CharFormatter;->literalChar(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3426
    :cond_0
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v0, p1}, Lantlr/TokenManager;->getTokenSymbolAt(I)Lantlr/TokenSymbol;

    move-result-object v0

    if-nez v0, :cond_1

    .line 3428
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3431
    :cond_1
    invoke-virtual {v0}, Lantlr/TokenSymbol;->getId()Ljava/lang/String;

    move-result-object v1

    .line 3432
    instance-of v2, v0, Lantlr/StringLiteralSymbol;

    if-eqz v2, :cond_4

    .line 3436
    check-cast v0, Lantlr/StringLiteralSymbol;

    .line 3437
    invoke-virtual {v0}, Lantlr/StringLiteralSymbol;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 3442
    :cond_2
    invoke-direct {p0, v1}, Lantlr/JavaCodeGenerator;->mangleLiteral(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    .line 3444
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :cond_3
    return-object p0

    :cond_4
    return-object v1
.end method

.method private lookaheadString(I)Ljava/lang/String;
    .locals 1

    .line 3471
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p0, p0, Lantlr/TreeWalkerGrammar;

    if-eqz p0, :cond_0

    .line 3472
    const-string p0, "_t.getType()"

    return-object p0

    .line 3474
    :cond_0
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

    .line 3484
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v0, v0, Lantlr/Tool;->literalsPrefix:Ljava/lang/String;

    const/4 v1, 0x1

    move v2, v1

    .line 3485
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    if-ge v2, v3, :cond_1

    .line 3486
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

    .line 3490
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

    .line 3492
    :cond_1
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-boolean p0, p0, Lantlr/Tool;->upperCaseMangledLiterals:Z

    if-eqz p0, :cond_2

    .line 3493
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method private mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V
    .locals 2

    .line 3577
    instance-of v0, p1, Lantlr/TreeElement;

    if-eqz v0, :cond_0

    .line 3578
    check-cast p1, Lantlr/TreeElement;

    iget-object p1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-direct {p0, p1, p2}, Lantlr/JavaCodeGenerator;->mapTreeVariable(Lantlr/AlternativeElement;Ljava/lang/String;)V

    return-void

    .line 3586
    :cond_0
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    .line 3587
    instance-of v0, p1, Lantlr/TokenRefElement;

    if-eqz v0, :cond_1

    .line 3589
    check-cast p1, Lantlr/TokenRefElement;

    iget-object p1, p1, Lantlr/TokenRefElement;->atomText:Ljava/lang/String;

    goto :goto_0

    .line 3591
    :cond_1
    instance-of v0, p1, Lantlr/RuleRefElement;

    if-eqz v0, :cond_2

    .line 3593
    check-cast p1, Lantlr/RuleRefElement;

    iget-object p1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_4

    .line 3598
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 3604
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    if-eqz v0, :cond_3

    .line 3600
    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3601
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    sget-object p2, Lantlr/JavaCodeGenerator;->NONUNIQUE:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 3604
    :cond_3
    invoke-virtual {v1, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-void
.end method

.method private setupGrammarParameters(Lantlr/Grammar;)V
    .locals 7

    .line 3664
    instance-of v0, p1, Lantlr/ParserGrammar;

    const-string v1, "null"

    const-string v2, "RecognitionException"

    const-string v3, "\""

    const-string v4, "AST"

    const-string v5, ""

    const-string v6, "ASTLabelType"

    if-eqz v0, :cond_1

    .line 3665
    iput-object v4, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 3666
    invoke-virtual {p1, v6}, Lantlr/Grammar;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3667
    invoke-virtual {p1, v6}, Lantlr/Grammar;->getOption(Ljava/lang/String;)Lantlr/Token;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3669
    invoke-virtual {p1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3, v3}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3671
    iput-object p1, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 3675
    :cond_0
    const-string p1, "Token "

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 3676
    iput-object v1, p0, Lantlr/JavaCodeGenerator;->labeledElementInit:Ljava/lang/String;

    .line 3677
    iput-object v5, p0, Lantlr/JavaCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    .line 3678
    iput-object v5, p0, Lantlr/JavaCodeGenerator;->commonExtraParams:Ljava/lang/String;

    .line 3679
    iput-object v5, p0, Lantlr/JavaCodeGenerator;->commonLocalVars:Ljava/lang/String;

    .line 3680
    const-string p1, "LT(1)"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 3681
    iput-object v2, p0, Lantlr/JavaCodeGenerator;->exceptionThrown:Ljava/lang/String;

    .line 3682
    const-string p1, "throw new NoViableAltException(LT(1), getFilename());"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->throwNoViable:Ljava/lang/String;

    return-void

    .line 3684
    :cond_1
    instance-of v0, p1, Lantlr/LexerGrammar;

    if-eqz v0, :cond_2

    .line 3685
    const-string p1, "char "

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 3686
    const-string p1, "\'\\0\'"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->labeledElementInit:Ljava/lang/String;

    .line 3687
    iput-object v5, p0, Lantlr/JavaCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    .line 3688
    const-string p1, "boolean _createToken"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->commonExtraParams:Ljava/lang/String;

    .line 3689
    const-string p1, "int _ttype; Token _token=null; int _begin=text.length();"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->commonLocalVars:Ljava/lang/String;

    .line 3690
    const-string p1, "LA(1)"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 3691
    iput-object v2, p0, Lantlr/JavaCodeGenerator;->exceptionThrown:Ljava/lang/String;

    .line 3692
    const-string p1, "throw new NoViableAltForCharException((char)LA(1), getFilename(), getLine(), getColumn());"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->throwNoViable:Ljava/lang/String;

    return-void

    .line 3694
    :cond_2
    instance-of v0, p1, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_5

    .line 3695
    iput-object v4, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 3696
    iput-object v4, p0, Lantlr/JavaCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 3697
    invoke-virtual {p1, v6}, Lantlr/Grammar;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3698
    invoke-virtual {p1, v6}, Lantlr/Grammar;->getOption(Ljava/lang/String;)Lantlr/Token;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 3700
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3, v3}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 3702
    iput-object v0, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    .line 3703
    iput-object v0, p0, Lantlr/JavaCodeGenerator;->labeledElementType:Ljava/lang/String;

    .line 3707
    :cond_3
    invoke-virtual {p1, v6}, Lantlr/Grammar;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 3708
    new-instance v0, Lantlr/Token;

    const/4 v3, 0x6

    invoke-direct {v0, v3, v4}, Lantlr/Token;-><init>(ILjava/lang/String;)V

    invoke-virtual {p1, v6, v0}, Lantlr/Grammar;->setOption(Ljava/lang/String;Lantlr/Token;)Z

    .line 3710
    :cond_4
    iput-object v1, p0, Lantlr/JavaCodeGenerator;->labeledElementInit:Ljava/lang/String;

    .line 3711
    const-string p1, "_t"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->commonExtraArgs:Ljava/lang/String;

    .line 3712
    const-string p1, "AST _t"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->commonExtraParams:Ljava/lang/String;

    .line 3713
    iput-object v5, p0, Lantlr/JavaCodeGenerator;->commonLocalVars:Ljava/lang/String;

    .line 3714
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "("

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ")_t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    .line 3715
    iput-object v2, p0, Lantlr/JavaCodeGenerator;->exceptionThrown:Ljava/lang/String;

    .line 3716
    const-string p1, "throw new NoViableAltException(_t);"

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->throwNoViable:Ljava/lang/String;

    return-void

    .line 3719
    :cond_5
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string p1, "Unknown grammar type"

    invoke-virtual {p0, p1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    return-void
.end method

.method private static suitableForCaseExpression(Lantlr/Alternative;)Z
    .locals 2

    .line 1999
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
.method protected _print(Ljava/lang/String;)V
    .locals 1

    .line 120
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    invoke-virtual {p0, p1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;I)V

    return-void
.end method

.method protected _print(Ljava/lang/String;I)V
    .locals 2

    const/16 v0, -0x378

    if-gtz p2, :cond_0

    if-ne p2, v0, :cond_1

    .line 124
    :cond_0
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v1

    invoke-interface {v1, p2}, Lantlr/JavaCodeGeneratorPrintWriterManager;->startMapping(I)V

    .line 125
    :cond_1
    invoke-super {p0, p1}, Lantlr/CodeGenerator;->_print(Ljava/lang/String;)V

    if-gtz p2, :cond_2

    if-eq p2, v0, :cond_2

    return-void

    .line 127
    :cond_2
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p0

    invoke-interface {p0}, Lantlr/JavaCodeGeneratorPrintWriterManager;->endMapping()V

    return-void
.end method

.method protected _println(Ljava/lang/String;)V
    .locals 1

    .line 131
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    invoke-virtual {p0, p1, v0}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;I)V

    return-void
.end method

.method protected _println(Ljava/lang/String;I)V
    .locals 2

    const/16 v0, -0x378

    if-gtz p2, :cond_0

    if-ne p2, v0, :cond_1

    .line 135
    :cond_0
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v1

    invoke-interface {v1, p2}, Lantlr/JavaCodeGeneratorPrintWriterManager;->startMapping(I)V

    .line 136
    :cond_1
    invoke-super {p0, p1}, Lantlr/CodeGenerator;->_println(Ljava/lang/String;)V

    if-gtz p2, :cond_2

    if-eq p2, v0, :cond_2

    return-void

    .line 138
    :cond_2
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p0

    invoke-interface {p0}, Lantlr/JavaCodeGeneratorPrintWriterManager;->endMapping()V

    return-void
.end method

.method protected addSemPred(Ljava/lang/String;)I
    .locals 1

    .line 147
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    invoke-virtual {v0, p1}, Lantlr/collections/impl/Vector;->appendElement(Ljava/lang/Object;)V

    .line 148
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    invoke-virtual {p0}, Lantlr/collections/impl/Vector;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public exitIfError()V
    .locals 1

    .line 152
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    invoke-virtual {v0}, Lantlr/Tool;->hasError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 153
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v0, "Exiting due to errors."

    invoke-virtual {p0, v0}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public gen()V
    .locals 3

    .line 162
    :try_start_0
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    iget-object v0, v0, Lantlr/DefineGrammarSymbols;->grammars:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 163
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 164
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/Grammar;

    .line 166
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-virtual {v1, v2}, Lantlr/Grammar;->setGrammarAnalyzer(Lantlr/LLkGrammarAnalyzer;)V

    .line 167
    invoke-virtual {v1, p0}, Lantlr/Grammar;->setCodeGenerator(Lantlr/CodeGenerator;)V

    .line 168
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v2, v1}, Lantlr/LLkGrammarAnalyzer;->setGrammar(Lantlr/Grammar;)V

    .line 170
    invoke-direct {p0, v1}, Lantlr/JavaCodeGenerator;->setupGrammarParameters(Lantlr/Grammar;)V

    .line 171
    invoke-virtual {v1}, Lantlr/Grammar;->generate()V

    .line 174
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->exitIfError()V

    goto :goto_0

    .line 178
    :cond_0
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    iget-object v0, v0, Lantlr/DefineGrammarSymbols;->tokenManagers:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 179
    :goto_1
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 180
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/TokenManager;

    .line 181
    invoke-interface {v1}, Lantlr/TokenManager;->isReadOnly()Z

    move-result v2

    if-nez v2, :cond_1

    .line 185
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->genTokenTypes(Lantlr/TokenManager;)V

    .line 187
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->genTokenInterchange(Lantlr/TokenManager;)V

    .line 189
    :cond_1
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->exitIfError()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_2
    return-void

    :catch_0
    move-exception v0

    .line 193
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lantlr/Tool;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/ActionElement;)V
    .locals 7

    .line 201
    const-string v0, ";"

    .line 0
    const-string v1, "currentAST.child = "

    const-string v2, "currentAST.root = "

    const-string v3, "genAction("

    .line 201
    iget v4, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 203
    :try_start_0
    invoke-virtual {p1}, Lantlr/ActionElement;->getLine()I

    move-result v5

    iput v5, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 204
    iget-boolean v5, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v5, :cond_0

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v6, ")"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 205
    :cond_0
    iget-boolean v3, p1, Lantlr/ActionElement;->isSemPred:Z

    if-eqz v3, :cond_1

    .line 206
    iget-object v0, p1, Lantlr/ActionElement;->actionText:Ljava/lang/String;

    iget p1, p1, Lantlr/ActionElement;->line:I

    invoke-virtual {p0, v0, p1}, Lantlr/JavaCodeGenerator;->genSemPred(Ljava/lang/String;I)V

    goto/16 :goto_0

    .line 209
    :cond_1
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v3, :cond_2

    .line 210
    const-string v3, "if ( inputState.guessing==0 ) {"

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 211
    iget v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 216
    :cond_2
    new-instance v3, Lantlr/ActionTransInfo;

    invoke-direct {v3}, Lantlr/ActionTransInfo;-><init>()V

    .line 217
    iget-object v5, p1, Lantlr/ActionElement;->actionText:Ljava/lang/String;

    invoke-virtual {p1}, Lantlr/ActionElement;->getLine()I

    move-result p1

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0, v5, p1, v6, v3}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object p1

    .line 222
    iget-object v5, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    if-eqz v5, :cond_3

    .line 227
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v6, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, " = ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, ")currentAST.root;"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 231
    :cond_3
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->printAction(Ljava/lang/String;)V

    .line 233
    iget-boolean p1, v3, Lantlr/ActionTransInfo;->assignToRoot:Z

    const/16 v5, -0x3e7

    if-eqz p1, :cond_4

    .line 235
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 237
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, "!=null &&"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object v1, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, ".getFirstChild()!=null ?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 238
    iget p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 239
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, ".getFirstChild() : "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object v1, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 240
    iget p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 241
    const-string p1, "currentAST.advanceChildToEnd();"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 244
    :cond_4
    iget-object p1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p1, p1, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz p1, :cond_5

    .line 245
    iget p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 246
    const-string p1, "}"

    invoke-virtual {p0, p1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    :cond_5
    :goto_0
    iput v4, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v4, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public gen(Lantlr/AlternativeBlock;)V
    .locals 4

    .line 258
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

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

    .line 259
    :cond_0
    const-string v0, "{"

    const/16 v1, -0x3e7

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 260
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 261
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 264
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 265
    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 266
    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 269
    :cond_1
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v2, p1}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/AlternativeBlock;)Z

    const/4 v2, 0x1

    .line 271
    invoke-virtual {p0, p1, v2}, Lantlr/JavaCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/JavaBlockFinishingInfo;

    move-result-object v2

    .line 272
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLine()I

    move-result p1

    invoke-direct {p0, v2, v3, p1}, Lantlr/JavaCodeGenerator;->genBlockFinish(Lantlr/JavaBlockFinishingInfo;Ljava/lang/String;I)V

    .line 274
    const-string p1, "}"

    invoke-virtual {p0, p1, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 277
    iput-object v0, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    return-void
.end method

.method public gen(Lantlr/BlockEndElement;)V
    .locals 2

    .line 286
    iget-boolean p0, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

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

    .line 293
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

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

    .line 295
    :cond_0
    invoke-virtual {p1}, Lantlr/CharLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 296
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/CharLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lantlr/CharLiteralElement;->getLine()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 299
    :cond_1
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v0, :cond_2

    .line 300
    invoke-virtual {p1}, Lantlr/CharLiteralElement;->getAutoGenType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    :cond_2
    const/4 v2, 0x0

    :cond_3
    iput-boolean v2, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 301
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 302
    iput-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    return-void
.end method

.method public gen(Lantlr/CharRangeElement;)V
    .locals 4

    const-string v0, "matchRange("

    .line 309
    iget v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 311
    :try_start_0
    invoke-virtual {p1}, Lantlr/CharRangeElement;->getLine()I

    move-result v2

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 312
    invoke-virtual {p1}, Lantlr/CharRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    iget v2, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v2, :cond_0

    .line 313
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/CharRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, " = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 315
    :cond_0
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lantlr/CharRangeElement;->getAutoGenType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_3

    .line 320
    const-string v3, "_saveIndex=text.length();"

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 323
    :cond_3
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lantlr/CharRangeElement;->beginText:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object p1, p1, Lantlr/CharRangeElement;->endText:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    if-eqz v2, :cond_4

    .line 326
    const-string p1, "text.setLength(_saveIndex);"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 329
    :cond_4
    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public gen(Lantlr/LexerGrammar;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 335
    const-string v2, ";"

    const-string v3, ""

    const-string v4, "}"

    .line 0
    const-string v5, "setCaseSensitive("

    const-string v6, "caseSensitiveLiterals = "

    const-string v7, "public "

    const-string v8, ", "

    const-string v9, " implements "

    const-string v10, "class "

    const-string v11, "antlr."

    const-string v12, "import antlr."

    .line 335
    iget v13, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v14, -0x3e7

    .line 337
    :try_start_0
    iput v14, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 339
    iget-boolean v15, v0, Lantlr/LexerGrammar;->debuggingOutput:Z

    if-eqz v15, :cond_0

    .line 340
    new-instance v15, Lantlr/collections/impl/Vector;

    invoke-direct {v15}, Lantlr/collections/impl/Vector;-><init>()V

    iput-object v15, v1, Lantlr/JavaCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    .line 342
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lantlr/JavaCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 343
    iget-object v15, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v15, v15, Lantlr/LexerGrammar;

    if-nez v15, :cond_1

    .line 344
    iget-object v15, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v14, "Internal error generating lexer"

    invoke-virtual {v15, v14}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 349
    :cond_1
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v14

    iget-object v15, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move/from16 v17, v13

    :try_start_1
    iget-object v13, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-interface {v14, v15, v13}, Lantlr/JavaCodeGeneratorPrintWriterManager;->setupOutput(Lantlr/Tool;Lantlr/Grammar;)Ljava/io/PrintWriter;

    move-result-object v13

    iput-object v13, v1, Lantlr/JavaCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    const/4 v13, 0x0

    .line 351
    iput-boolean v13, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    const/4 v14, 0x1

    .line 352
    iput-boolean v14, v1, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 354
    iput v13, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 357
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->genHeader()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 361
    :try_start_2
    iget-object v15, v1, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v15, v3}, Lantlr/DefineGrammarSymbols;->getHeaderActionLine(Ljava/lang/String;)I

    move-result v15

    iput v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 362
    iget-object v15, v1, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v15, v3}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v15, -0x3e7

    .line 364
    :try_start_3
    iput v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 369
    const-string v15, "import java.io.InputStream;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 370
    const-string v15, "import antlr.TokenStreamException;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 371
    const-string v15, "import antlr.TokenStreamIOException;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 372
    const-string v15, "import antlr.TokenStreamRecognitionException;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 373
    const-string v15, "import antlr.CharStreamException;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 374
    const-string v15, "import antlr.CharStreamIOException;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 375
    const-string v15, "import antlr.ANTLRException;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 376
    const-string v15, "import java.io.Reader;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 377
    const-string v15, "import java.util.Hashtable;"

    invoke-virtual {v1, v15}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 378
    new-instance v15, Ljava/lang/StringBuffer;

    invoke-direct {v15, v12}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v12, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v12}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 379
    const-string v12, "import antlr.InputBuffer;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 380
    const-string v12, "import antlr.ByteBuffer;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 381
    const-string v12, "import antlr.CharBuffer;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 382
    const-string v12, "import antlr.Token;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 383
    const-string v12, "import antlr.CommonToken;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 384
    const-string v12, "import antlr.RecognitionException;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 385
    const-string v12, "import antlr.NoViableAltForCharException;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 386
    const-string v12, "import antlr.MismatchedCharException;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 387
    const-string v12, "import antlr.TokenStream;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 388
    const-string v12, "import antlr.ANTLRHashString;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 389
    const-string v12, "import antlr.LexerSharedInputState;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 390
    const-string v12, "import antlr.collections.impl.BitSet;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 391
    const-string v12, "import antlr.SemanticException;"

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 394
    iget-object v12, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v12, v12, Lantlr/Grammar;->preambleAction:Lantlr/Token;

    invoke-virtual {v12}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 398
    iget-object v12, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v12, v12, Lantlr/Grammar;->superClass:Ljava/lang/String;

    if-eqz v12, :cond_2

    .line 399
    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v11, v11, Lantlr/Grammar;->superClass:Ljava/lang/String;

    goto :goto_0

    .line 402
    :cond_2
    new-instance v12, Ljava/lang/StringBuffer;

    invoke-direct {v12, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v11}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    .line 406
    :goto_0
    iget-object v12, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v12, v12, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v12, :cond_3

    .line 407
    iget-object v12, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v12, v12, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 411
    :cond_3
    const-string v12, "public"

    .line 412
    iget-object v15, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v15, v15, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    move/from16 v16, v14

    const-string v14, "classHeaderPrefix"

    invoke-virtual {v15, v14}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lantlr/Token;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 413
    const-string v15, "\""

    if-eqz v14, :cond_4

    .line 414
    :try_start_4
    invoke-virtual {v14}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v15, v15}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_4

    move-object v12, v14

    .line 420
    :cond_4
    new-instance v14, Ljava/lang/StringBuffer;

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    const-string v14, " "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 421
    new-instance v12, Ljava/lang/StringBuffer;

    invoke-direct {v12, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v10, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v10}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    const-string v12, " extends "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 422
    new-instance v10, Ljava/lang/StringBuffer;

    invoke-direct {v10, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v9, v9, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v9}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    sget-object v10, Lantlr/JavaCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, ", TokenStream"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 423
    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v9, v9, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v10, "classHeaderSuffix"

    invoke-virtual {v9, v10}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lantlr/Token;

    if-eqz v9, :cond_5

    .line 425
    invoke-virtual {v9}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v15, v15}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_5

    .line 427
    new-instance v10, Ljava/lang/StringBuffer;

    invoke-direct {v10, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 430
    :cond_5
    const-string v8, " {"

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 433
    iget-object v8, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v8, v8, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v8}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v9, v9, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v9}, Lantlr/Token;->getLine()I

    move-result v9

    iget-object v10, v1, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v11, 0x0

    invoke-virtual {v1, v8, v9, v10, v11}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v9, v9, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v9}, Lantlr/Token;->getLine()I

    move-result v9

    invoke-virtual {v1, v8, v9}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;I)V

    .line 442
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "(InputStream in) {"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 443
    iget v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v8, v8, 0x1

    iput v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 444
    const-string v8, "this(new ByteBuffer(in));"

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 445
    iget v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v8, v8, -0x1

    iput v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 446
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 452
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "(Reader in) {"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 453
    iget v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v8, v8, 0x1

    iput v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 454
    const-string v8, "this(new CharBuffer(in));"

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 455
    iget v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v8, v8, -0x1

    iput v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 456
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 458
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "(InputBuffer ib) {"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 459
    iget v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v8, v8, 0x1

    iput v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 461
    iget-object v8, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v8, v8, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v8, :cond_6

    .line 462
    const-string v8, "this(new LexerSharedInputState(new antlr.debug.DebuggingInputBuffer(ib)));"

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 464
    :cond_6
    const-string v8, "this(new LexerSharedInputState(ib));"

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 465
    :goto_1
    iget v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v8, v8, -0x1

    iput v8, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 466
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 471
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v7}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, "(LexerSharedInputState state) {"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 472
    iget v7, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 474
    const-string v7, "super(state);"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 477
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v7, :cond_7

    .line 478
    const-string v7, "  ruleNames  = _ruleNames;"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 479
    const-string v7, "  semPredNames = _semPredNames;"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 480
    const-string v7, "  setupDebugging();"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 486
    :cond_7
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-boolean v6, v0, Lantlr/LexerGrammar;->caseSensitiveLiterals:Z

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 487
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-boolean v0, v0, Lantlr/LexerGrammar;->caseSensitive:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, ");"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 492
    const-string v0, "literals = new Hashtable();"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 493
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v0}, Lantlr/TokenManager;->getTokenSymbolKeys()Ljava/util/Enumeration;

    move-result-object v0

    .line 494
    :cond_8
    :goto_2
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 495
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 496
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x22

    if-ne v5, v6, :cond_8

    .line 499
    iget-object v5, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v5, v2}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v2

    .line 500
    instance-of v5, v2, Lantlr/StringLiteralSymbol;

    if-eqz v5, :cond_8

    .line 501
    check-cast v2, Lantlr/StringLiteralSymbol;

    .line 502
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "literals.put(new ANTLRHashString("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v2}, Lantlr/StringLiteralSymbol;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, ", this), new Integer("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v2}, Lantlr/StringLiteralSymbol;->getTokenType()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v5, "));"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 505
    :cond_9
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 508
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 511
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v0, :cond_c

    .line 512
    const-string v0, "private static final String _ruleNames[] = {"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 514
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 516
    :cond_a
    :goto_3
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 517
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lantlr/GrammarSymbol;

    .line 518
    instance-of v5, v2, Lantlr/RuleSymbol;

    if-eqz v5, :cond_a

    .line 519
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "  \""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    check-cast v2, Lantlr/RuleSymbol;

    invoke-virtual {v2}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v5, "\","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_3

    .line 521
    :cond_b
    const-string v0, "};"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 527
    :cond_c
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->genNextToken()V

    .line 530
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    move v2, v13

    .line 532
    :goto_4
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_e

    .line 533
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lantlr/RuleSymbol;

    .line 535
    invoke-virtual {v5}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v6

    const-string v7, "mnextToken"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    add-int/lit8 v6, v2, 0x1

    .line 536
    invoke-virtual {v1, v5, v13, v2}, Lantlr/JavaCodeGenerator;->genRule(Lantlr/RuleSymbol;ZI)V

    move v2, v6

    .line 538
    :cond_d
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->exitIfError()V

    goto :goto_4

    .line 542
    :cond_e
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v0, :cond_f

    .line 543
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->genSemPredMap()V

    .line 546
    :cond_f
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->bitsetsUsed:Lantlr/collections/impl/Vector;

    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v2, Lantlr/LexerGrammar;

    iget-object v2, v2, Lantlr/LexerGrammar;->charVocabulary:Lantlr/collections/impl/BitSet;

    invoke-virtual {v2}, Lantlr/collections/impl/BitSet;->size()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lantlr/JavaCodeGenerator;->genBitsets(Lantlr/collections/impl/Vector;I)V

    .line 548
    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 549
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 552
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v0

    invoke-interface {v0}, Lantlr/JavaCodeGeneratorPrintWriterManager;->finishOutput()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move/from16 v2, v17

    .line 554
    iput v2, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception v0

    move/from16 v2, v17

    const/16 v15, -0x3e7

    .line 364
    :try_start_5
    iput v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move/from16 v2, v17

    goto :goto_5

    :catchall_3
    move-exception v0

    move v2, v13

    .line 554
    :goto_5
    iput v2, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
.end method

.method public gen(Lantlr/OneOrMoreBlock;)V
    .locals 13

    .line 562
    const-string v0, "}"

    .line 0
    const-string v1, "nongreedy (...)+ loop; exit depth is "

    const-string v2, "_loop"

    const-string v3, "int "

    const-string v4, "_cnt_"

    const-string v5, "_cnt"

    const-string v6, "gen+("

    .line 562
    iget v7, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 564
    :try_start_0
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLine()I

    move-result v8

    iput v8, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 565
    iget-boolean v8, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v8, :cond_0

    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v9, ")"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 568
    :cond_0
    const-string v6, "{"

    const/16 v8, -0x3e7

    invoke-virtual {p0, v6, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 569
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 570
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 571
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 574
    :cond_1
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v5, p1, Lantlr/OneOrMoreBlock;->ID:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    .line 576
    :goto_0
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v5, "=0;"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 577
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 578
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 581
    :cond_2
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lantlr/OneOrMoreBlock;->ID:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 583
    :goto_1
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 584
    const-string v3, "do {"

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 585
    iget v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v5, 0x1

    add-int/2addr v3, v5

    iput v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 588
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 591
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 592
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 593
    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 596
    :cond_3
    iget-object v6, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v6, v6, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v6, p1}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/OneOrMoreBlock;)Z

    .line 609
    iget-object v6, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v6, v6, Lantlr/Grammar;->maxk:I

    .line 611
    iget-boolean v9, p1, Lantlr/OneOrMoreBlock;->greedy:Z

    const/4 v10, 0x0

    if-nez v9, :cond_4

    iget v9, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    iget-object v11, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v11, v11, Lantlr/Grammar;->maxk:I

    if-gt v9, v11, :cond_4

    iget-object v9, p1, Lantlr/OneOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    iget v11, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    aget-object v9, v9, v11

    invoke-virtual {v9}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 615
    iget v6, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    goto :goto_2

    .line 617
    :cond_4
    iget-boolean v9, p1, Lantlr/OneOrMoreBlock;->greedy:Z

    if-nez v9, :cond_5

    iget v9, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v11, 0x7fffffff

    if-ne v9, v11, :cond_5

    :goto_2
    move v9, v5

    goto :goto_3

    :cond_5
    move v9, v10

    .line 624
    :goto_3
    const-string v11, "if ( "

    if-eqz v9, :cond_7

    .line 625
    :try_start_1
    iget-boolean v9, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v9, :cond_6

    .line 626
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v12, Ljava/lang/StringBuffer;

    invoke-direct {v12, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lantlr/OneOrMoreBlock;->exitLookaheadDepth:I

    invoke-virtual {v12, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 629
    :cond_6
    iget-object v1, p1, Lantlr/OneOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    invoke-virtual {p0, v1, v6}, Lantlr/JavaCodeGenerator;->getLookaheadTestExpression([Lantlr/Lookahead;I)Ljava/lang/String;

    move-result-object v1

    .line 632
    const-string v6, "// nongreedy exit test"

    invoke-virtual {p0, v6, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 633
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v8, ">=1 && "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v6, ") break "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v6, ";"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v6, -0x378

    invoke-virtual {p0, v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 636
    :cond_7
    invoke-virtual {p0, p1, v10}, Lantlr/JavaCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/JavaBlockFinishingInfo;

    move-result-object v1

    .line 637
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v8, ">=1 ) { break "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v6, "; } else {"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lantlr/OneOrMoreBlock;->getLine()I

    move-result p1

    invoke-direct {p0, v1, v2, p1}, Lantlr/JavaCodeGenerator;->genBlockFinish(Lantlr/JavaBlockFinishingInfo;Ljava/lang/String;I)V

    .line 643
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, "++;"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 644
    iget p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr p1, v5

    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 645
    const-string p1, "} while (true);"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 646
    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 649
    iput-object v3, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 651
    iput v7, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v7, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public gen(Lantlr/ParserGrammar;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 657
    const-string v0, "protected "

    const-string v2, ");"

    const-string v3, "public "

    const-string v4, "  tokenNames = _tokenNames;"

    const-string v5, "}"

    const-string v6, ""

    .line 0
    const-string v7, ", "

    const-string v8, "       implements "

    const-string v9, "class "

    const-string v10, "antlr."

    const-string v11, "import antlr."

    .line 657
    iget v12, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v13, -0x3e7

    .line 659
    :try_start_0
    iput v13, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    move-object/from16 v14, p1

    .line 662
    iget-boolean v15, v14, Lantlr/ParserGrammar;->debuggingOutput:Z

    if-eqz v15, :cond_0

    .line 663
    new-instance v15, Lantlr/collections/impl/Vector;

    invoke-direct {v15}, Lantlr/collections/impl/Vector;-><init>()V

    iput-object v15, v1, Lantlr/JavaCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    .line 665
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lantlr/JavaCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 666
    iget-object v14, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v14, v14, Lantlr/ParserGrammar;

    if-nez v14, :cond_1

    .line 667
    iget-object v14, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v15, "Internal error generating parser"

    invoke-virtual {v14, v15}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 672
    :cond_1
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v14

    iget-object v15, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v13, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-interface {v14, v15, v13}, Lantlr/JavaCodeGeneratorPrintWriterManager;->setupOutput(Lantlr/Tool;Lantlr/Grammar;)Ljava/io/PrintWriter;

    move-result-object v13

    iput-object v13, v1, Lantlr/JavaCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    .line 674
    iget-object v13, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v13, v13, Lantlr/Grammar;->buildAST:Z

    iput-boolean v13, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    const/4 v13, 0x0

    .line 676
    iput v13, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 679
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->genHeader()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 682
    :try_start_1
    iget-object v14, v1, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v14, v6}, Lantlr/DefineGrammarSymbols;->getHeaderActionLine(Ljava/lang/String;)I

    move-result v14

    iput v14, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 683
    iget-object v14, v1, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v14, v6}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v14, -0x3e7

    .line 685
    :try_start_2
    iput v14, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 689
    const-string v14, "import antlr.TokenBuffer;"

    invoke-virtual {v1, v14}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 690
    const-string v14, "import antlr.TokenStreamException;"

    invoke-virtual {v1, v14}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 691
    const-string v14, "import antlr.TokenStreamIOException;"

    invoke-virtual {v1, v14}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 692
    const-string v14, "import antlr.ANTLRException;"

    invoke-virtual {v1, v14}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 693
    new-instance v14, Ljava/lang/StringBuffer;

    invoke-direct {v14, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v11}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v14, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    const-string v14, ";"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 694
    const-string v11, "import antlr.Token;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 695
    const-string v11, "import antlr.TokenStream;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 696
    const-string v11, "import antlr.RecognitionException;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 697
    const-string v11, "import antlr.NoViableAltException;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 698
    const-string v11, "import antlr.MismatchedTokenException;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 699
    const-string v11, "import antlr.SemanticException;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 700
    const-string v11, "import antlr.ParserSharedInputState;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 701
    const-string v11, "import antlr.collections.impl.BitSet;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 702
    iget-boolean v11, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    if-eqz v11, :cond_2

    .line 703
    const-string v11, "import antlr.collections.AST;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 704
    const-string v11, "import java.util.Hashtable;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 705
    const-string v11, "import antlr.ASTFactory;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 706
    const-string v11, "import antlr.ASTPair;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 707
    const-string v11, "import antlr.collections.impl.ASTArray;"

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 711
    :cond_2
    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v11, v11, Lantlr/Grammar;->preambleAction:Lantlr/Token;

    invoke-virtual {v11}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 715
    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v11, v11, Lantlr/Grammar;->superClass:Ljava/lang/String;

    if-eqz v11, :cond_3

    .line 716
    iget-object v10, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v10, v10, Lantlr/Grammar;->superClass:Ljava/lang/String;

    goto :goto_0

    .line 718
    :cond_3
    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v10, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v10}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    .line 721
    :goto_0
    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v11, v11, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v11, :cond_4

    .line 722
    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v11, v11, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 726
    :cond_4
    const-string v11, "public"

    .line 727
    iget-object v14, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v14, v14, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v15, "classHeaderPrefix"

    invoke-virtual {v14, v15}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lantlr/Token;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 728
    const-string v15, "\""

    if-eqz v14, :cond_5

    .line 729
    :try_start_3
    invoke-virtual {v14}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v15, v15}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_5

    move-object v11, v14

    .line 735
    :cond_5
    new-instance v14, Ljava/lang/StringBuffer;

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    const-string v14, " "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 736
    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v9}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v11, " extends "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 737
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v8, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v8, v8, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v8}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    sget-object v9, Lantlr/JavaCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 739
    iget-object v8, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v8, v8, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v9, "classHeaderSuffix"

    invoke-virtual {v8, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lantlr/Token;

    if-eqz v8, :cond_6

    .line 741
    invoke-virtual {v8}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v15, v15}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 743
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 745
    :cond_6
    const-string v7, " {"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 749
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v7, :cond_9

    .line 750
    const-string v7, "private static final String _ruleNames[] = {"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 752
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v7}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v7

    .line 754
    :cond_7
    :goto_1
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-eqz v8, :cond_8

    .line 755
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lantlr/GrammarSymbol;

    .line 756
    instance-of v9, v8, Lantlr/RuleSymbol;

    if-eqz v9, :cond_7

    .line 757
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    const-string v10, "  \""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    check-cast v8, Lantlr/RuleSymbol;

    invoke-virtual {v8}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "\","

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 759
    :cond_8
    const-string v7, "};"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 763
    :cond_9
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v7}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v8, v8, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v8}, Lantlr/Token;->getLine()I

    move-result v8

    iget-object v9, v1, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v10, 0x0

    invoke-virtual {v1, v7, v8, v9, v10}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v8, v8, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v8}, Lantlr/Token;->getLine()I

    move-result v8

    invoke-virtual {v1, v7, v8}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;I)V

    .line 769
    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 770
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    iget-object v8, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v8}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, "(TokenBuffer tokenBuf, int k) {"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 771
    const-string v7, "  super(tokenBuf,k);"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 772
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 775
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->debuggingOutput:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-string v8, "  semPredNames = _semPredNames;"

    const-string v9, "  ruleNames  = _ruleNames;"

    if-eqz v7, :cond_a

    .line 776
    :try_start_4
    invoke-virtual {v1, v9}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 777
    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 778
    const-string v7, "  setupDebugging(tokenBuf);"

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 780
    :cond_a
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v7, v7, Lantlr/Grammar;->buildAST:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const-string v10, "  astFactory = new ASTFactory(getTokenTypeToASTClassMap());"

    const-string v11, "  buildTokenTypeASTClassMap();"

    if-eqz v7, :cond_b

    .line 781
    :try_start_5
    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 782
    invoke-virtual {v1, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 784
    :cond_b
    invoke-virtual {v1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 785
    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 787
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    iget-object v14, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v14}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v14, "(TokenBuffer tokenBuf) {"

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 788
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v14, "  this(tokenBuf,"

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    iget-object v14, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v14, v14, Lantlr/Grammar;->maxk:I

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 789
    invoke-virtual {v1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 790
    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 793
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v7}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v7, "(TokenStream lexer, int k) {"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 794
    const-string v0, "  super(lexer,k);"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 795
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 799
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v0, :cond_c

    .line 800
    invoke-virtual {v1, v9}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 801
    invoke-virtual {v1, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 802
    const-string v0, "  setupDebugging(lexer);"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 804
    :cond_c
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_d

    .line 805
    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 806
    invoke-virtual {v1, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 808
    :cond_d
    invoke-virtual {v1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 809
    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 811
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v7}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v7, "(TokenStream lexer) {"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 812
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "  this(lexer,"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 813
    invoke-virtual {v1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 814
    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 816
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v3}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, "(ParserSharedInputState state) {"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 817
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "  super(state,"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v3, v3, Lantlr/Grammar;->maxk:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 818
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 819
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_e

    .line 820
    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 821
    invoke-virtual {v1, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 823
    :cond_e
    invoke-virtual {v1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 824
    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 827
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    move v2, v13

    .line 829
    :goto_2
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_11

    .line 830
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lantlr/GrammarSymbol;

    .line 831
    instance-of v4, v3, Lantlr/RuleSymbol;

    if-eqz v4, :cond_10

    .line 832
    check-cast v3, Lantlr/RuleSymbol;

    .line 833
    iget-object v4, v3, Lantlr/RuleSymbol;->references:Lantlr/collections/impl/Vector;

    invoke-virtual {v4}, Lantlr/collections/impl/Vector;->size()I

    move-result v4

    if-nez v4, :cond_f

    const/4 v4, 0x1

    goto :goto_3

    :cond_f
    move v4, v13

    :goto_3
    add-int/lit8 v7, v2, 0x1

    invoke-virtual {v1, v3, v4, v2}, Lantlr/JavaCodeGenerator;->genRule(Lantlr/RuleSymbol;ZI)V

    move v2, v7

    .line 835
    :cond_10
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->exitIfError()V

    goto :goto_2

    .line 839
    :cond_11
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->genTokenStrings()V

    .line 841
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_12

    .line 842
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->genTokenASTNodeMap()V

    .line 846
    :cond_12
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->bitsetsUsed:Lantlr/collections/impl/Vector;

    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v2}, Lantlr/TokenManager;->maxTokenType()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lantlr/JavaCodeGenerator;->genBitsets(Lantlr/collections/impl/Vector;I)V

    .line 849
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v0, :cond_13

    .line 850
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->genSemPredMap()V

    .line 853
    :cond_13
    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 854
    invoke-virtual {v1, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 857
    invoke-virtual {v1}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v0

    invoke-interface {v0}, Lantlr/JavaCodeGeneratorPrintWriterManager;->finishOutput()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 859
    iput v12, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception v0

    const/16 v14, -0x3e7

    .line 685
    :try_start_6
    iput v14, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    .line 859
    iput v12, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
.end method

.method public gen(Lantlr/RuleRefElement;)V
    .locals 7

    const-string v0, "\'"

    const-string v1, "genRR("

    .line 867
    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 869
    :try_start_0
    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v3

    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 870
    iget-boolean v3, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v3, :cond_0

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v4, ")"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 871
    :cond_0
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v1

    check-cast v1, Lantlr/RuleSymbol;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 872
    const-string v3, "Rule \'"

    if-eqz v1, :cond_10

    :try_start_1
    invoke-virtual {v1}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v4

    if-eqz v4, :cond_10

    .line 877
    instance-of v4, v1, Lantlr/RuleSymbol;

    if-nez v4, :cond_1

    .line 879
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, "\' does not name a grammar rule"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v3}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v1, v0, v3, v4, p1}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    .line 883
    :cond_1
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genErrorTryForElement(Lantlr/AlternativeElement;)V

    .line 887
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget v0, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_2

    .line 890
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v4, " = _t==ASTNULL ? null : "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v4, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v4, ";"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 894
    :cond_2
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    const/4 v4, 0x3

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    move-result v0

    if-ne v0, v4, :cond_4

    .line 895
    :cond_3
    const-string v0, "_saveIndex=text.length();"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 899
    :cond_4
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->printTabs()V

    .line 900
    iget-object v0, p1, Lantlr/RuleRefElement;->idAssign:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 902
    iget-object v0, v1, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 903
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, "\' has no return type"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v3}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v5

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result v6

    invoke-virtual {v0, v1, v3, v5, v6}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 905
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

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_0

    .line 909
    :cond_6
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-nez v0, :cond_7

    iget v0, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_7

    iget-object v0, v1, Lantlr/RuleSymbol;->block:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 910
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, "\' returns a value"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v3}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v5

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result v6

    invoke-virtual {v0, v1, v3, v5, v6}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 915
    :cond_7
    :goto_0
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->GenRuleInvocation(Lantlr/RuleRefElement;)V

    .line 918
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    move-result v0

    if-ne v0, v4, :cond_9

    .line 919
    :cond_8
    const-string v0, "text.setLength(_saveIndex);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 923
    :cond_9
    iget v0, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_f

    .line 924
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    :cond_a
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    .line 936
    :cond_b
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 938
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "_AST = ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ")returnAST;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 940
    :cond_c
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    if-eqz v0, :cond_e

    .line 941
    invoke-virtual {p1}, Lantlr/RuleRefElement;->getAutoGenType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_d

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    .line 947
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "Internal: encountered ^ after rule reference"

    invoke-virtual {v0, v1}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_1

    .line 944
    :cond_d
    const-string v0, "astFactory.addASTChild(currentAST, returnAST);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 955
    :cond_e
    :goto_1
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 956
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "=_returnToken;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 964
    :cond_f
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genErrorCatchForElement(Lantlr/AlternativeElement;)V

    goto :goto_2

    .line 874
    :cond_10
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, "\' is not defined"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v3}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getLine()I

    move-result v4

    invoke-virtual {p1}, Lantlr/RuleRefElement;->getColumn()I

    move-result p1

    invoke-virtual {v0, v1, v3, v4, p1}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 966
    :goto_2
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public gen(Lantlr/StringLiteralElement;)V
    .locals 3

    .line 974
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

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

    .line 977
    :cond_0
    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v0, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_1

    .line 978
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getLine()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 982
    :cond_1
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 985
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v0, :cond_2

    .line 986
    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getAutoGenType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    :cond_2
    const/4 v2, 0x0

    :cond_3
    iput-boolean v2, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 989
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 991
    iput-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 994
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_4

    .line 995
    const-string v0, "_t = _t.getNextSibling();"

    invoke-virtual {p1}, Lantlr/StringLiteralElement;->getLine()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    :cond_4
    return-void
.end method

.method public gen(Lantlr/TokenRangeElement;)V
    .locals 2

    .line 1003
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genErrorTryForElement(Lantlr/AlternativeElement;)V

    .line 1004
    invoke-virtual {p1}, Lantlr/TokenRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_0

    .line 1005
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/TokenRangeElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lantlr/TokenRangeElement;->getLine()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1009
    :cond_0
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 1012
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "matchRange("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/TokenRangeElement;->beginText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p1, Lantlr/TokenRangeElement;->endText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lantlr/TokenRangeElement;->getLine()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1013
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genErrorCatchForElement(Lantlr/AlternativeElement;)V

    return-void
.end method

.method public gen(Lantlr/TokenRefElement;)V
    .locals 3

    .line 1020
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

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

    .line 1021
    :cond_0
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_1

    .line 1022
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "Token reference found in lexer"

    invoke-virtual {v0, v1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 1024
    :cond_1
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genErrorTryForElement(Lantlr/AlternativeElement;)V

    .line 1026
    invoke-virtual {p1}, Lantlr/TokenRefElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget v0, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v0, :cond_2

    .line 1027
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/TokenRefElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lantlr/TokenRefElement;->getLine()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1031
    :cond_2
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 1033
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 1034
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genErrorCatchForElement(Lantlr/AlternativeElement;)V

    .line 1037
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_3

    .line 1038
    const-string v0, "_t = _t.getNextSibling();"

    invoke-virtual {p1}, Lantlr/TokenRefElement;->getLine()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    :cond_3
    return-void
.end method

.method public gen(Lantlr/TreeElement;)V
    .locals 8

    const-string v0, "ASTPair __currentAST"

    const-string v1, "AST __t"

    .line 1043
    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1045
    :try_start_0
    invoke-virtual {p1}, Lantlr/TreeElement;->getLine()I

    move-result v3

    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1047
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, " = _t;"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1050
    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v1}, Lantlr/GrammarAtom;->getLabel()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1051
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v3, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v3}, Lantlr/GrammarAtom;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, " = _t==ASTNULL ? null :("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, ")_t;"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v3}, Lantlr/GrammarAtom;->getLine()I

    move-result v3

    invoke-virtual {p0, v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1055
    :cond_0
    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v1}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result v1

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ne v1, v3, :cond_1

    .line 1056
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v3, "Suffixing a root node with \'!\' is not implemented"

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v5}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lantlr/TreeElement;->getLine()I

    move-result v6

    invoke-virtual {p1}, Lantlr/TreeElement;->getColumn()I

    move-result v7

    invoke-virtual {v1, v3, v5, v6, v7}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    .line 1058
    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v1, v4}, Lantlr/GrammarAtom;->setAutoGenType(I)V

    .line 1060
    :cond_1
    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v1}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    .line 1061
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v3, "Suffixing a root node with \'^\' is redundant; already a root"

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v5}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lantlr/TreeElement;->getLine()I

    move-result v6

    invoke-virtual {p1}, Lantlr/TreeElement;->getColumn()I

    move-result v7

    invoke-virtual {v1, v3, v5, v6, v7}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 1063
    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v1, v4}, Lantlr/GrammarAtom;->setAutoGenType(I)V

    .line 1067
    :cond_2
    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-direct {p0, v1}, Lantlr/JavaCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 1068
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v1, v1, Lantlr/Grammar;->buildAST:Z

    if-eqz v1, :cond_3

    .line 1070
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = currentAST.copy();"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1072
    const-string v0, "currentAST.root = currentAST.child;"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1073
    const-string v0, "currentAST.child = null;"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1077
    :cond_3
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    instance-of v0, v0, Lantlr/WildcardElement;

    if-eqz v0, :cond_4

    .line 1078
    const-string v0, "if ( _t==null ) throw new MismatchedTokenException();"

    iget-object v1, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {v1}, Lantlr/GrammarAtom;->getLine()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    goto :goto_0

    .line 1081
    :cond_4
    iget-object v0, p1, Lantlr/TreeElement;->root:Lantlr/GrammarAtom;

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->genMatch(Lantlr/GrammarAtom;)V

    .line 1084
    :goto_0
    const-string v0, "_t = _t.getFirstChild();"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1087
    :goto_1
    invoke-virtual {p1}, Lantlr/TreeElement;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v1

    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 1088
    invoke-virtual {p1, v0}, Lantlr/TreeElement;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v1

    .line 1089
    iget-object v1, v1, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    :goto_2
    if-eqz v1, :cond_5

    .line 1091
    invoke-virtual {v1}, Lantlr/AlternativeElement;->generate()V

    .line 1092
    iget-object v1, v1, Lantlr/AlternativeElement;->next:Lantlr/AlternativeElement;

    goto :goto_2

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1096
    :cond_6
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ";"

    if-eqz v0, :cond_7

    .line 1099
    :try_start_1
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "currentAST = __currentAST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget v3, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1102
    :cond_7
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "_t = __t"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget p1, p1, Lantlr/TreeElement;->ID:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1104
    const-string p1, "_t = _t.getNextSibling();"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1106
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public gen(Lantlr/TreeWalkerGrammar;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1112
    const-string v0, "}"

    const-string v1, ""

    .line 0
    const-string v2, "public "

    const-string v3, ", "

    const-string v4, "       implements "

    const-string v5, "class "

    const-string v6, "antlr."

    const-string v7, "import antlr."

    .line 1112
    iget v8, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v9, -0x3e7

    .line 1114
    :try_start_0
    iput v9, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1116
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 1117
    iget-object p1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p1, p1, Lantlr/TreeWalkerGrammar;

    if-nez p1, :cond_0

    .line 1118
    iget-object p1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v10, "Internal error generating tree-walker"

    invoke-virtual {p1, v10}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 1123
    :cond_0
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p1

    iget-object v10, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v11, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-interface {p1, v10, v11}, Lantlr/JavaCodeGeneratorPrintWriterManager;->setupOutput(Lantlr/Tool;Lantlr/Grammar;)Ljava/io/PrintWriter;

    move-result-object p1

    iput-object p1, p0, Lantlr/JavaCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    .line 1125
    iget-object p1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p1, p1, Lantlr/Grammar;->buildAST:Z

    iput-boolean p1, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    const/4 p1, 0x0

    .line 1126
    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1129
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->genHeader()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1132
    :try_start_1
    iget-object v10, p0, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v10, v1}, Lantlr/DefineGrammarSymbols;->getHeaderActionLine(Ljava/lang/String;)I

    move-result v10

    iput v10, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1133
    iget-object v10, p0, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v10, v1}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1135
    :try_start_2
    iput v9, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1139
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v7}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v9, ";"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1140
    const-string v7, "import antlr.Token;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1141
    const-string v7, "import antlr.collections.AST;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1142
    const-string v7, "import antlr.RecognitionException;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1143
    const-string v7, "import antlr.ANTLRException;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1144
    const-string v7, "import antlr.NoViableAltException;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1145
    const-string v7, "import antlr.MismatchedTokenException;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1146
    const-string v7, "import antlr.SemanticException;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1147
    const-string v7, "import antlr.collections.impl.BitSet;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1148
    const-string v7, "import antlr.ASTPair;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1149
    const-string v7, "import antlr.collections.impl.ASTArray;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1152
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->preambleAction:Lantlr/Token;

    invoke-virtual {v7}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1156
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->superClass:Ljava/lang/String;

    if-eqz v7, :cond_1

    .line 1157
    iget-object v6, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v6, v6, Lantlr/Grammar;->superClass:Ljava/lang/String;

    goto :goto_0

    .line 1160
    :cond_1
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v6}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1162
    :goto_0
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1165
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v7, :cond_2

    .line 1166
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 1170
    :cond_2
    const-string v7, "public"

    .line 1171
    iget-object v9, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v9, v9, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v10, "classHeaderPrefix"

    invoke-virtual {v9, v10}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lantlr/Token;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1172
    const-string v10, "\""

    if-eqz v9, :cond_3

    .line 1173
    :try_start_3
    invoke-virtual {v9}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v10, v10}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_3

    move-object v7, v9

    .line 1179
    :cond_3
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v9, " "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 1180
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v5}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v7, " extends "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 1181
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v4}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    sget-object v5, Lantlr/JavaCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1182
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->options:Ljava/util/Hashtable;

    const-string v5, "classHeaderSuffix"

    invoke-virtual {v4, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lantlr/Token;

    if-eqz v4, :cond_4

    .line 1184
    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v10, v10}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1186
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 1189
    :cond_4
    const-string v3, " {"

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1192
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v4}, Lantlr/Token;->getLine()I

    move-result v4

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v6, 0x0

    invoke-virtual {p0, v3, v4, v5, v6}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->classMemberAction:Lantlr/Token;

    invoke-virtual {v4}, Lantlr/Token;->getLine()I

    move-result v4

    invoke-virtual {p0, v3, v4}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;I)V

    .line 1198
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "() {"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1199
    iget v2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1200
    const-string v2, "tokenNames = _tokenNames;"

    invoke-virtual {p0, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1201
    iget v2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v2, v3

    iput v2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1202
    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1203
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1206
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v2}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v2

    move v4, p1

    .line 1209
    :goto_1
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 1210
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lantlr/GrammarSymbol;

    .line 1211
    instance-of v6, v5, Lantlr/RuleSymbol;

    if-eqz v6, :cond_6

    .line 1212
    check-cast v5, Lantlr/RuleSymbol;

    .line 1213
    iget-object v6, v5, Lantlr/RuleSymbol;->references:Lantlr/collections/impl/Vector;

    invoke-virtual {v6}, Lantlr/collections/impl/Vector;->size()I

    move-result v6

    if-nez v6, :cond_5

    move v6, v3

    goto :goto_2

    :cond_5
    move v6, p1

    :goto_2
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {p0, v5, v6, v4}, Lantlr/JavaCodeGenerator;->genRule(Lantlr/RuleSymbol;ZI)V

    move v4, v7

    .line 1215
    :cond_6
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->exitIfError()V

    goto :goto_1

    .line 1219
    :cond_7
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->genTokenStrings()V

    .line 1222
    iget-object p1, p0, Lantlr/JavaCodeGenerator;->bitsetsUsed:Lantlr/collections/impl/Vector;

    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v2}, Lantlr/TokenManager;->maxTokenType()I

    move-result v2

    invoke-virtual {p0, p1, v2}, Lantlr/JavaCodeGenerator;->genBitsets(Lantlr/collections/impl/Vector;I)V

    .line 1225
    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1226
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1229
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p1

    invoke-interface {p1}, Lantlr/JavaCodeGeneratorPrintWriterManager;->finishOutput()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1231
    iput v8, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    .line 1135
    :try_start_4
    iput v9, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    .line 1231
    iput v8, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public gen(Lantlr/WildcardElement;)V
    .locals 4

    const-string v0, "matchNot("

    .line 1239
    iget v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1241
    :try_start_0
    invoke-virtual {p1}, Lantlr/WildcardElement;->getLine()I

    move-result v2

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1243
    invoke-virtual {p1}, Lantlr/WildcardElement;->getLabel()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    iget v2, p0, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v2, :cond_0

    .line 1244
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/WildcardElement;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, " = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1248
    :cond_0
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 1250
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_1

    .line 1251
    const-string p1, "if ( _t==null ) throw new MismatchedTokenException();"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 1253
    :cond_1
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    if-eqz v2, :cond_5

    .line 1254
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    const/4 v2, 0x3

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lantlr/WildcardElement;->getAutoGenType()I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 1256
    :cond_2
    const-string v0, "_saveIndex=text.length();"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1258
    :cond_3
    const-string v0, "matchNot(EOF_CHAR);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1259
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lantlr/WildcardElement;->getAutoGenType()I

    move-result p1

    if-ne p1, v2, :cond_6

    .line 1261
    :cond_4
    const-string p1, "text.setLength(_saveIndex);"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 1265
    :cond_5
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lantlr/JavaCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1269
    :cond_6
    :goto_0
    iget-object p1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p1, p1, Lantlr/TreeWalkerGrammar;

    if-eqz p1, :cond_7

    .line 1270
    const-string p1, "_t = _t.getNextSibling();"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1273
    :cond_7
    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public gen(Lantlr/ZeroOrMoreBlock;)V
    .locals 12

    const-string v0, "if ("

    const-string v1, "nongreedy (...)* loop; exit depth is "

    const-string v2, "break "

    const-string v3, "_loop"

    const-string v4, "gen*("

    .line 1281
    iget v5, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1283
    :try_start_0
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLine()I

    move-result v6

    iput v6, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1284
    iget-boolean v6, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v6, :cond_0

    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v7, ")"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1285
    :cond_0
    const-string v4, "{"

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1286
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 1288
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1289
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 1292
    :cond_1
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lantlr/ZeroOrMoreBlock;->ID:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1294
    :goto_0
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v6, ":"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1295
    const-string v4, "do {"

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1296
    iget v4, p0, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v6, 0x1

    add-int/2addr v4, v6

    iput v4, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1299
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 1302
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 1303
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 1304
    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLabel()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 1307
    :cond_2
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v7, p1}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/ZeroOrMoreBlock;)Z

    .line 1320
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    .line 1322
    iget-boolean v8, p1, Lantlr/ZeroOrMoreBlock;->greedy:Z

    const/4 v9, 0x0

    if-nez v8, :cond_3

    iget v8, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    iget-object v10, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v10, v10, Lantlr/Grammar;->maxk:I

    if-gt v8, v10, :cond_3

    iget-object v8, p1, Lantlr/ZeroOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    iget v10, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    aget-object v8, v8, v10

    invoke-virtual {v8}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 1326
    iget v7, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    goto :goto_1

    .line 1328
    :cond_3
    iget-boolean v8, p1, Lantlr/ZeroOrMoreBlock;->greedy:Z

    if-nez v8, :cond_4

    iget v8, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v10, 0x7fffffff

    if-ne v8, v10, :cond_4

    :goto_1
    move v8, v6

    goto :goto_2

    :cond_4
    move v8, v9

    .line 1332
    :goto_2
    const-string v10, ";"

    if-eqz v8, :cond_6

    .line 1333
    :try_start_1
    iget-boolean v8, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v8, :cond_5

    .line 1334
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lantlr/ZeroOrMoreBlock;->exitLookaheadDepth:I

    invoke-virtual {v11, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1337
    :cond_5
    iget-object v1, p1, Lantlr/ZeroOrMoreBlock;->exitCache:[Lantlr/Lookahead;

    invoke-virtual {p0, v1, v7}, Lantlr/JavaCodeGenerator;->getLookaheadTestExpression([Lantlr/Lookahead;I)Ljava/lang/String;

    move-result-object v1

    .line 1340
    const-string v7, "// nongreedy exit test"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1341
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ") break "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1344
    :cond_6
    invoke-virtual {p0, p1, v9}, Lantlr/JavaCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/JavaBlockFinishingInfo;

    move-result-object v0

    .line 1345
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lantlr/ZeroOrMoreBlock;->getLine()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lantlr/JavaCodeGenerator;->genBlockFinish(Lantlr/JavaBlockFinishingInfo;Ljava/lang/String;I)V

    .line 1347
    iget p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr p1, v6

    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1348
    const-string p1, "} while (true);"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1349
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1352
    iput-object v4, p0, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1354
    iput v5, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v5, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method protected genASTDeclaration(Lantlr/AlternativeElement;)V
    .locals 1

    .line 2239
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;)V

    return-void
.end method

.method protected genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;)V
    .locals 1

    .line 2243
    invoke-virtual {p1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2248
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2252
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

    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2255
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    invoke-virtual {p0, p1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V
    .locals 8

    .line 1364
    iget-boolean v0, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 1365
    invoke-virtual {p1}, Lantlr/Alternative;->getAutoGen()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    iput-boolean v3, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    .line 1367
    iget-boolean v3, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v3, :cond_1

    .line 1368
    invoke-virtual {p1}, Lantlr/Alternative;->getAutoGen()Z

    move-result v4

    if-eqz v4, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 1371
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    .line 1372
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    .line 1375
    iget-object v4, p1, Lantlr/Alternative;->exceptionSpec:Lantlr/ExceptionSpec;

    if-eqz v4, :cond_2

    .line 1376
    iget-object v4, p1, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v4}, Lantlr/AlternativeElement;->getLine()I

    move-result v4

    const-string v5, "try {      // for error handling"

    invoke-virtual {p0, v5, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1377
    iget v4, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/2addr v4, v2

    iput v4, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1380
    :cond_2
    iget-object v4, p1, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    .line 1381
    :goto_1
    instance-of v5, v4, Lantlr/BlockEndElement;

    if-nez v5, :cond_3

    .line 1382
    invoke-virtual {v4}, Lantlr/AlternativeElement;->generate()V

    .line 1383
    iget-object v4, v4, Lantlr/AlternativeElement;->next:Lantlr/AlternativeElement;

    goto :goto_1

    .line 1386
    :cond_3
    iget-boolean v4, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    if-eqz v4, :cond_5

    .line 1387
    instance-of v4, p2, Lantlr/RuleBlock;

    if-eqz v4, :cond_4

    .line 1389
    check-cast p2, Lantlr/RuleBlock;

    .line 1390
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->hasSyntacticPredicate:Z

    .line 1394
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p2}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v4, "_AST = ("

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    iget-object v4, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v4, ")currentAST.root;"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 v4, -0x378

    invoke-virtual {p0, p2, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1395
    iget-object p2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean p2, p2, Lantlr/Grammar;->hasSyntacticPredicate:Z

    goto :goto_2

    .line 1400
    :cond_4
    invoke-virtual {p2}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 1403
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v5}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lantlr/AlternativeBlock;->getLine()I

    move-result v6

    invoke-virtual {p2}, Lantlr/AlternativeBlock;->getColumn()I

    move-result p2

    const-string v7, "Labeled subrules not yet supported"

    invoke-virtual {v4, v7, v5, v6, p2}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 1407
    :cond_5
    :goto_2
    iget-object p2, p1, Lantlr/Alternative;->exceptionSpec:Lantlr/ExceptionSpec;

    if-eqz p2, :cond_6

    .line 1409
    iget p2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr p2, v2

    iput p2, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1410
    const-string p2, "}"

    const/16 v2, -0x3e7

    invoke-virtual {p0, p2, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1411
    iget-object p1, p1, Lantlr/Alternative;->exceptionSpec:Lantlr/ExceptionSpec;

    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->genErrorHandler(Lantlr/ExceptionSpec;)V

    .line 1414
    :cond_6
    iput-boolean v0, p0, Lantlr/JavaCodeGenerator;->genAST:Z

    .line 1415
    iput-boolean v3, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 1417
    iput-object v1, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    return-void
.end method

.method protected genBitsets(Lantlr/collections/impl/Vector;I)V
    .locals 2

    .line 1433
    const-string v0, ""

    const/16 v1, -0x3e7

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 1434
    :goto_0
    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1435
    invoke-virtual {p1, v0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/collections/impl/BitSet;

    .line 1437
    invoke-virtual {v1, p2}, Lantlr/collections/impl/BitSet;->growToInclude(I)V

    .line 1438
    invoke-direct {p0, v1, v0}, Lantlr/JavaCodeGenerator;->genBitSet(Lantlr/collections/impl/BitSet;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected genBlockInitAction(Lantlr/AlternativeBlock;)V
    .locals 4

    .line 1546
    iget-object v0, p1, Lantlr/AlternativeBlock;->initAction:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1547
    iget-object v0, p1, Lantlr/AlternativeBlock;->initAction:Ljava/lang/String;

    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLine()I

    move-result v1

    iget-object v2, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lantlr/AlternativeBlock;->getLine()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lantlr/JavaCodeGenerator;->printAction(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method protected genBlockPreamble(Lantlr/AlternativeBlock;)V
    .locals 9

    .line 1558
    instance-of v0, p1, Lantlr/RuleBlock;

    if-eqz v0, :cond_7

    .line 1559
    check-cast p1, Lantlr/RuleBlock;

    .line 1560
    iget-object v0, p1, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    .line 1561
    :goto_0
    iget-object v1, p1, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_7

    .line 1562
    iget-object v1, p1, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v1, v0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/AlternativeElement;

    .line 1563
    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1565
    :try_start_0
    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLine()I

    move-result v3

    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1572
    instance-of v3, v1, Lantlr/RuleRefElement;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ";"

    const-string v5, " = "

    const-string v6, " "

    if-nez v3, :cond_2

    :try_start_1
    instance-of v3, v1, Lantlr/AlternativeBlock;

    if-eqz v3, :cond_0

    instance-of v3, v1, Lantlr/RuleBlock;

    if-nez v3, :cond_0

    instance-of v3, v1, Lantlr/SynPredBlock;

    if-eqz v3, :cond_2

    .line 1612
    :cond_0
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v7, p0, Lantlr/JavaCodeGenerator;->labeledElementType:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->labeledElementInit:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1616
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->buildAST:Z

    if-eqz v3, :cond_6

    .line 1617
    instance-of v3, v1, Lantlr/GrammarAtom;

    if-eqz v3, :cond_1

    move-object v3, v1

    check-cast v3, Lantlr/GrammarAtom;

    invoke-virtual {v3}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1619
    move-object v3, v1

    check-cast v3, Lantlr/GrammarAtom;

    .line 1620
    invoke-virtual {v3}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1623
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;)V

    goto/16 :goto_1

    .line 1579
    :cond_2
    instance-of v3, v1, Lantlr/RuleRefElement;

    if-nez v3, :cond_3

    move-object v3, v1

    check-cast v3, Lantlr/AlternativeBlock;

    iget-boolean v3, v3, Lantlr/AlternativeBlock;->not:Z

    if-eqz v3, :cond_3

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    move-object v7, v1

    check-cast v7, Lantlr/AlternativeBlock;

    iget-object v8, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v8, v8, Lantlr/LexerGrammar;

    invoke-interface {v3, v7, v8}, Lantlr/LLkGrammarAnalyzer;->subruleCanBeInverted(Lantlr/AlternativeBlock;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1587
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v7, p0, Lantlr/JavaCodeGenerator;->labeledElementType:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->labeledElementInit:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1588
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->buildAST:Z

    if-eqz v3, :cond_6

    .line 1589
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;)V

    goto :goto_1

    .line 1593
    :cond_3
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->buildAST:Z

    if-eqz v3, :cond_4

    .line 1597
    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->genASTDeclaration(Lantlr/AlternativeElement;)V

    .line 1599
    :cond_4
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v3, v3, Lantlr/LexerGrammar;

    if-eqz v3, :cond_5

    .line 1600
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, "Token "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v7, "=null;"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1602
    :cond_5
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v3, v3, Lantlr/TreeWalkerGrammar;

    if-eqz v3, :cond_6

    .line 1605
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v7, p0, Lantlr/JavaCodeGenerator;->labeledElementType:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v1}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v3, p0, Lantlr/JavaCodeGenerator;->labeledElementInit:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1628
    :cond_6
    :goto_1
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception p1

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1

    :cond_7
    return-void
.end method

.method protected genCases(Lantlr/collections/impl/BitSet;I)V
    .locals 8

    const-string v0, "genCases("

    .line 1639
    iget v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1641
    :try_start_0
    iput p2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1642
    iget-boolean p2, p0, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz p2, :cond_0

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1645
    :cond_0
    invoke-virtual {p1}, Lantlr/collections/impl/BitSet;->toArray()[I

    move-result-object p1

    .line 1647
    iget-object p2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of p2, p2, Lantlr/LexerGrammar;

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    const/4 p2, 0x4

    goto :goto_0

    :cond_1
    move p2, v0

    :goto_0
    const/4 v2, 0x0

    move v4, v0

    move v5, v4

    move v3, v2

    .line 1650
    :goto_1
    array-length v6, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, ""

    if-ge v3, v6, :cond_4

    if-ne v5, v0, :cond_2

    .line 1652
    :try_start_1
    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_2

    .line 1655
    :cond_2
    const-string v4, "  "

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 1657
    :goto_2
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "case "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    aget v6, p1, v3

    invoke-direct {p0, v6}, Lantlr/JavaCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v6, ":"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    if-ne v5, p2, :cond_3

    .line 1660
    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    move v4, v0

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

    .line 1670
    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1673
    :cond_5
    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/JavaBlockFinishingInfo;
    .locals 26

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "match("

    const-string v3, "genCommonBlock("

    .line 1690
    iget v4, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1692
    :try_start_0
    invoke-virtual {v0}, Lantlr/AlternativeBlock;->getLine()I

    move-result v5

    iput v5, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1696
    new-instance v5, Lantlr/JavaBlockFinishingInfo;

    invoke-direct {v5}, Lantlr/JavaBlockFinishingInfo;-><init>()V

    .line 1697
    iget-boolean v6, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v6, :cond_0

    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v7, ")"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1700
    :cond_0
    iget-boolean v3, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v3, :cond_1

    .line 1701
    invoke-virtual {v0}, Lantlr/AlternativeBlock;->getAutoGen()Z

    move-result v8

    if-eqz v8, :cond_1

    move v8, v7

    goto :goto_0

    :cond_1
    move v8, v6

    :goto_0
    iput-boolean v8, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    .line 1703
    iget-boolean v8, v1, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v8, :cond_2

    .line 1704
    invoke-virtual {v0}, Lantlr/AlternativeBlock;->getAutoGen()Z

    move-result v9

    if-eqz v9, :cond_2

    move v9, v7

    goto :goto_1

    :cond_2
    move v9, v6

    :goto_1
    iput-boolean v9, v1, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 1707
    iget-boolean v9, v0, Lantlr/AlternativeBlock;->not:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string v10, ""

    if-eqz v9, :cond_6

    :try_start_1
    iget-object v9, v1, Lantlr/JavaCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    iget-object v11, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v11, v11, Lantlr/LexerGrammar;

    invoke-interface {v9, v0, v11}, Lantlr/LLkGrammarAnalyzer;->subruleCanBeInverted(Lantlr/AlternativeBlock;Z)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 1711
    iget-boolean v3, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v3, :cond_3

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, "special case: ~(subrule)"

    invoke-virtual {v3, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1712
    :cond_3
    iget-object v3, v1, Lantlr/JavaCodeGenerator;->analyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v3, v7, v0}, Lantlr/LLkGrammarAnalyzer;->look(ILantlr/AlternativeBlock;)Lantlr/Lookahead;

    move-result-object v3

    .line 1714
    invoke-virtual {v0}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    iget v6, v1, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    if-nez v6, :cond_4

    .line 1715
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0}, Lantlr/AlternativeBlock;->getLabel()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, " = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    iget-object v7, v1, Lantlr/JavaCodeGenerator;->lt1Value:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, ";"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1719
    :cond_4
    invoke-direct/range {p0 .. p1}, Lantlr/JavaCodeGenerator;->genElementAST(Lantlr/AlternativeElement;)V

    .line 1722
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_5

    .line 1723
    const-string v10, "_t,"

    .line 1727
    :cond_5
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v2, v3, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->markBitsetForGen(Lantlr/collections/impl/BitSet;)I

    move-result v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, ");"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1730
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_9

    .line 1731
    const-string v0, "_t = _t.getNextSibling();"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 1737
    :cond_6
    invoke-virtual {v0}, Lantlr/AlternativeBlock;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v2

    invoke-virtual {v2}, Lantlr/collections/impl/Vector;->size()I

    move-result v2

    if-ne v2, v7, :cond_a

    .line 1738
    invoke-virtual {v0, v6}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v2

    .line 1740
    iget-object v9, v2, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v9, :cond_7

    .line 1741
    iget-object v9, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v11, "Syntactic predicate superfluous for single alternative"

    iget-object v12, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v12}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v6}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v13

    iget-object v13, v13, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v13}, Lantlr/SynPredBlock;->getLine()I

    move-result v13

    invoke-virtual {v0, v6}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v14

    iget-object v14, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v14}, Lantlr/SynPredBlock;->getColumn()I

    move-result v14

    invoke-virtual {v9, v11, v12, v13, v14}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    :cond_7
    if-eqz p2, :cond_a

    .line 1749
    iget-object v3, v2, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 1751
    iget-object v3, v2, Lantlr/Alternative;->semPred:Ljava/lang/String;

    iget v6, v0, Lantlr/AlternativeBlock;->line:I

    invoke-virtual {v1, v3, v6}, Lantlr/JavaCodeGenerator;->genSemPred(Ljava/lang/String;I)V

    .line 1753
    :cond_8
    invoke-virtual {v1, v2, v0}, Lantlr/JavaCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 1994
    :cond_9
    :goto_2
    iput v4, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-object v5

    :cond_a
    move v2, v6

    move v9, v2

    .line 1768
    :goto_3
    :try_start_2
    invoke-virtual {v0}, Lantlr/AlternativeBlock;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v11

    invoke-virtual {v11}, Lantlr/collections/impl/Vector;->size()I

    move-result v11

    if-ge v2, v11, :cond_c

    .line 1769
    invoke-virtual {v0, v2}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v11

    .line 1770
    invoke-static {v11}, Lantlr/JavaCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v11

    if-eqz v11, :cond_b

    add-int/lit8 v9, v9, 0x1

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1776
    :cond_c
    iget v2, v1, Lantlr/JavaCodeGenerator;->makeSwitchThreshold:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    const-string v11, "{"

    const-string v12, "if (_t==null) _t=ASTNULL;"

    const-string v13, "}"

    if-lt v9, v2, :cond_11

    .line 1778
    :try_start_3
    invoke-direct {v1, v7}, Lantlr/JavaCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object v2

    .line 1781
    iget-object v9, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v9, v9, Lantlr/TreeWalkerGrammar;

    if-eqz v9, :cond_d

    .line 1782
    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1784
    :cond_d
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    const-string v14, "switch ( "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v9, ") {"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    move v2, v6

    .line 1785
    :goto_4
    iget-object v9, v0, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v9}, Lantlr/collections/impl/Vector;->size()I

    move-result v9

    if-ge v2, v9, :cond_10

    .line 1786
    invoke-virtual {v0, v2}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v9

    .line 1789
    invoke-static {v9}, Lantlr/JavaCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v14

    if-nez v14, :cond_e

    move/from16 v16, v7

    goto :goto_5

    .line 1792
    :cond_e
    iget-object v14, v9, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v14, v14, v7

    .line 1793
    iget-object v15, v14, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v15}, Lantlr/collections/impl/BitSet;->degree()I

    move-result v15

    if-nez v15, :cond_f

    invoke-virtual {v14}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v15

    if-nez v15, :cond_f

    .line 1794
    iget-object v14, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v15, "Alternate omitted due to empty prediction set"

    iget-object v6, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v6}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v6

    move/from16 v16, v7

    iget-object v7, v9, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v7}, Lantlr/AlternativeElement;->getLine()I

    move-result v7

    iget-object v9, v9, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v9}, Lantlr/AlternativeElement;->getColumn()I

    move-result v9

    invoke-virtual {v14, v15, v6, v7, v9}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_5

    :cond_f
    move/from16 v16, v7

    .line 1799
    iget-object v6, v14, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    iget-object v7, v9, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v7}, Lantlr/AlternativeElement;->getLine()I

    move-result v7

    invoke-virtual {v1, v6, v7}, Lantlr/JavaCodeGenerator;->genCases(Lantlr/collections/impl/BitSet;I)V

    .line 1800
    iget-object v6, v9, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v6}, Lantlr/AlternativeElement;->getLine()I

    move-result v6

    invoke-virtual {v1, v11, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1801
    iget v6, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v6, v6, 0x1

    iput v6, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1802
    invoke-virtual {v1, v9, v0}, Lantlr/JavaCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V

    .line 1803
    const-string v6, "break;"

    const/16 v7, -0x3e7

    invoke-virtual {v1, v6, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1804
    iget v6, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1805
    invoke-virtual {v1, v13, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    :goto_5
    add-int/lit8 v2, v2, 0x1

    move/from16 v7, v16

    goto :goto_4

    :cond_10
    move/from16 v16, v7

    .line 1808
    const-string v2, "default:"

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1809
    iget v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    move/from16 v2, v16

    goto :goto_6

    :cond_11
    move/from16 v16, v7

    const/4 v2, 0x0

    .line 1825
    :goto_6
    iget-object v6, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v6, v6, Lantlr/LexerGrammar;

    if-eqz v6, :cond_12

    iget-object v6, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v6, v6, Lantlr/Grammar;->maxk:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_7

    :cond_12
    const/4 v6, 0x0

    :goto_7
    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_8
    if-ltz v6, :cond_27

    .line 1827
    :try_start_4
    iget-boolean v14, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v14, :cond_13

    :try_start_5
    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuffer;

    invoke-direct {v15}, Ljava/lang/StringBuffer;-><init>()V

    move/from16 p2, v2

    const-string v2, "checking depth "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_9

    :cond_13
    move/from16 p2, v2

    :goto_9
    const/4 v2, 0x0

    .line 1828
    :goto_a
    :try_start_6
    iget-object v14, v0, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v14}, Lantlr/collections/impl/Vector;->size()I

    move-result v14

    if-ge v2, v14, :cond_26

    .line 1829
    invoke-virtual {v0, v2}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v14

    .line 1830
    iget-boolean v15, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v15, :cond_14

    :try_start_7
    sget-object v15, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move/from16 v17, v7

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    move/from16 v18, v9

    const-string v9, "genAlt: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_b

    :cond_14
    move/from16 v17, v7

    move/from16 v18, v9

    :goto_b
    if-eqz p2, :cond_15

    .line 1835
    invoke-static {v14}, Lantlr/JavaCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v7

    if-eqz v7, :cond_15

    .line 1836
    iget-boolean v7, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v7, :cond_18

    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v9, "ignoring alt because it was in the switch"

    invoke-virtual {v7, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_d

    .line 1843
    :cond_15
    :try_start_8
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v7, v7, Lantlr/LexerGrammar;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v7, :cond_1a

    .line 1847
    :try_start_9
    iget v7, v14, Lantlr/Alternative;->lookaheadDepth:I

    const v9, 0x7fffffff

    if-ne v7, v9, :cond_16

    .line 1850
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    :cond_16
    move/from16 v9, v16

    :goto_c
    if-lt v7, v9, :cond_17

    .line 1852
    iget-object v9, v14, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v9, v9, v7

    invoke-virtual {v9}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v9

    if-eqz v9, :cond_17

    add-int/lit8 v7, v7, -0x1

    const/4 v9, 0x1

    goto :goto_c

    :cond_17
    if-eq v7, v6, :cond_19

    .line 1859
    iget-boolean v9, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    if-eqz v9, :cond_18

    .line 1860
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuffer;

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    const-string v15, "ignoring alt because effectiveDepth!=altDepth;"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v14

    invoke-virtual {v14, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v14, "!="

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_18
    :goto_d
    move/from16 v19, v2

    move/from16 v24, v4

    move-object/from16 v22, v5

    move/from16 v20, v6

    move/from16 v25, v8

    move-object/from16 v23, v10

    move-object/from16 v21, v11

    move/from16 v7, v17

    move/from16 v9, v18

    goto/16 :goto_14

    .line 1863
    :cond_19
    invoke-virtual {v1, v14, v7}, Lantlr/JavaCodeGenerator;->lookaheadIsEmpty(Lantlr/Alternative;I)Z

    move-result v9

    .line 1864
    invoke-virtual {v1, v14, v7}, Lantlr/JavaCodeGenerator;->getLookaheadTestExpression(Lantlr/Alternative;I)Ljava/lang/String;

    move-result-object v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_e

    .line 1867
    :cond_1a
    :try_start_a
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    invoke-virtual {v1, v14, v7}, Lantlr/JavaCodeGenerator;->lookaheadIsEmpty(Lantlr/Alternative;I)Z

    move-result v9

    .line 1868
    iget-object v7, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v7, v7, Lantlr/Grammar;->maxk:I

    invoke-virtual {v1, v14, v7}, Lantlr/JavaCodeGenerator;->getLookaheadTestExpression(Lantlr/Alternative;I)Ljava/lang/String;

    move-result-object v7

    .line 1871
    :goto_e
    iget v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    move/from16 v19, v2

    .line 1873
    :try_start_b
    iget-object v2, v14, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    invoke-virtual {v2}, Lantlr/AlternativeElement;->getLine()I

    move-result v2

    iput v2, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 1876
    iget-object v2, v14, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    const/16 v16, 0x1

    aget-object v2, v2, v16

    iget-object v2, v2, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v2}, Lantlr/collections/impl/BitSet;->degree()I

    move-result v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    move/from16 v20, v6

    const-string v6, "if "

    move/from16 v22, v9

    const-string v9, "else if "

    move-object/from16 v23, v10

    const-string v10, " {"

    move/from16 v24, v4

    const/16 v4, 0x7f

    if-le v2, v4, :cond_1c

    :try_start_c
    invoke-static {v14}, Lantlr/JavaCodeGenerator;->suitableForCaseExpression(Lantlr/Alternative;)Z

    move-result v2

    if-eqz v2, :cond_1c

    if-nez v17, :cond_1b

    .line 1879
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_10

    .line 1882
    :cond_1b
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto :goto_10

    .line 1885
    :cond_1c
    const-string v2, "else {"

    if-eqz v22, :cond_1e

    :try_start_d
    iget-object v4, v14, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-nez v4, :cond_1e

    iget-object v4, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-nez v4, :cond_1e

    if-nez v17, :cond_1d

    .line 1893
    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_f

    .line 1896
    :cond_1d
    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    :goto_f
    const/4 v2, 0x0

    .line 1898
    iput-boolean v2, v5, Lantlr/JavaBlockFinishingInfo;->needAnErrorClause:Z

    :goto_10
    move-object/from16 v22, v5

    move/from16 v25, v8

    move-object/from16 v21, v11

    goto/16 :goto_12

    .line 1904
    :cond_1e
    iget-object v4, v14, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-eqz v4, :cond_21

    .line 1908
    new-instance v4, Lantlr/ActionTransInfo;

    invoke-direct {v4}, Lantlr/ActionTransInfo;-><init>()V

    move-object/from16 v21, v11

    .line 1909
    iget-object v11, v14, Lantlr/Alternative;->semPred:Ljava/lang/String;

    move-object/from16 v22, v5

    iget v5, v0, Lantlr/AlternativeBlock;->line:I

    move/from16 v25, v8

    iget-object v8, v1, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v1, v11, v5, v8, v4}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v4

    .line 1917
    iget-object v5, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v5, v5, Lantlr/ParserGrammar;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    const-string v8, "))"

    const-string v11, "("

    if-nez v5, :cond_1f

    :try_start_e
    iget-object v5, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v5, v5, Lantlr/LexerGrammar;

    if-eqz v5, :cond_20

    :cond_1f
    iget-object v5, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v5, v5, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v5, :cond_20

    .line 1920
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v7, "&& fireSemanticPredicateEvaluated(antlr.debug.SemanticPredicateEvent.PREDICTING,"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    iget-object v7, v1, Lantlr/JavaCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {v7, v4}, Lantlr/CharFormatter;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/JavaCodeGenerator;->addSemPred(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v7, ","

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_11

    .line 1924
    :cond_20
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v7, "&&("

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_11

    :cond_21
    move-object/from16 v22, v5

    move/from16 v25, v8

    move-object/from16 v21, v11

    :goto_11
    if-lez v17, :cond_23

    .line 1930
    iget-object v4, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v4, :cond_22

    .line 1931
    iget-object v4, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v4}, Lantlr/SynPredBlock;->getLine()I

    move-result v4

    invoke-virtual {v1, v2, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 1932
    iget v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1933
    iget-object v2, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v1, v2, v7}, Lantlr/JavaCodeGenerator;->genSynPred(Lantlr/SynPredBlock;Ljava/lang/String;)V

    add-int/lit8 v9, v18, 0x1

    goto :goto_13

    .line 1937
    :cond_22
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_12

    .line 1941
    :cond_23
    iget-object v2, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v2, :cond_24

    .line 1942
    iget-object v2, v14, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v1, v2, v7}, Lantlr/JavaCodeGenerator;->genSynPred(Lantlr/SynPredBlock;Ljava/lang/String;)V

    goto :goto_12

    .line 1947
    :cond_24
    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_25

    .line 1948
    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 1950
    :cond_25
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    :goto_12
    move/from16 v9, v18

    .line 1956
    :goto_13
    :try_start_f
    iput v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    add-int/lit8 v7, v17, 0x1

    .line 1960
    iget v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1961
    invoke-virtual {v1, v14, v0}, Lantlr/JavaCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V

    .line 1962
    iget v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1963
    invoke-virtual {v1, v13}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    :goto_14
    add-int/lit8 v2, v19, 0x1

    move/from16 v6, v20

    move-object/from16 v11, v21

    move-object/from16 v5, v22

    move-object/from16 v10, v23

    move/from16 v4, v24

    move/from16 v8, v25

    const/16 v16, 0x1

    goto/16 :goto_a

    :catchall_0
    move-exception v0

    goto :goto_15

    :catchall_1
    move-exception v0

    move/from16 v24, v4

    .line 1956
    :goto_15
    iput v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0

    :cond_26
    move/from16 v20, v6

    add-int/lit8 v6, v20, -0x1

    move/from16 v2, p2

    const/16 v16, 0x1

    goto/16 :goto_8

    :catchall_2
    move-exception v0

    move/from16 v24, v4

    :goto_16
    move/from16 v3, v24

    goto/16 :goto_1b

    :cond_27
    move/from16 p2, v2

    move/from16 v24, v4

    move-object/from16 v22, v5

    move/from16 v25, v8

    const/4 v0, 0x1

    :goto_17
    if-gt v0, v9, :cond_28

    .line 1968
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 1972
    :cond_28
    iput-boolean v3, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    move/from16 v0, v25

    .line 1975
    iput-boolean v0, v1, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz p2, :cond_2a

    .line 1979
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/16 v16, 0x1

    add-int/lit8 v0, v0, -0x1

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 1980
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, v22

    iput-object v0, v2, Lantlr/JavaBlockFinishingInfo;->postscript:Ljava/lang/String;

    const/4 v9, 0x1

    .line 1981
    iput-boolean v9, v2, Lantlr/JavaBlockFinishingInfo;->generatedSwitch:Z

    if-lez v7, :cond_29

    move v6, v9

    goto :goto_18

    :cond_29
    const/4 v6, 0x0

    .line 1982
    :goto_18
    iput-boolean v6, v2, Lantlr/JavaBlockFinishingInfo;->generatedAnIf:Z

    goto :goto_1a

    :cond_2a
    move-object/from16 v2, v22

    const/4 v9, 0x1

    .line 1987
    iput-object v10, v2, Lantlr/JavaBlockFinishingInfo;->postscript:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1988
    iput-boolean v0, v2, Lantlr/JavaBlockFinishingInfo;->generatedSwitch:Z

    if-lez v7, :cond_2b

    move v6, v9

    goto :goto_19

    :cond_2b
    move v6, v0

    .line 1989
    :goto_19
    iput-boolean v6, v2, Lantlr/JavaBlockFinishingInfo;->generatedAnIf:Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    :goto_1a
    move/from16 v3, v24

    .line 1994
    iput v3, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-object v2

    :catchall_3
    move-exception v0

    goto :goto_16

    :catchall_4
    move-exception v0

    move v3, v4

    :goto_1b
    iput v3, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
.end method

.method protected genHeader()V
    .locals 3

    .line 2260
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "// $ANTLR "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    sget-object v1, Lantlr/Tool;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ": \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v2, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v2, v2, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lantlr/Tool;->fileMinusPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "\" -> \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".java\"$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, -0x3e7

    invoke-virtual {p0, v0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    return-void
.end method

.method protected genMatch(Lantlr/GrammarAtom;)V
    .locals 2

    .line 2278
    instance-of v0, p1, Lantlr/StringLiteralElement;

    if-eqz v0, :cond_1

    .line 2279
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_0

    .line 2280
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genMatchUsingAtomText(Lantlr/GrammarAtom;)V

    return-void

    .line 2283
    :cond_0
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genMatchUsingAtomTokenType(Lantlr/GrammarAtom;)V

    return-void

    .line 2286
    :cond_1
    instance-of v0, p1, Lantlr/CharLiteralElement;

    if-eqz v0, :cond_3

    .line 2287
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_2

    .line 2288
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genMatchUsingAtomText(Lantlr/GrammarAtom;)V

    return-void

    .line 2291
    :cond_2
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "cannot ref character literals in grammar: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->error(Ljava/lang/String;)V

    return-void

    .line 2294
    :cond_3
    instance-of v0, p1, Lantlr/TokenRefElement;

    if-eqz v0, :cond_4

    .line 2295
    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->genMatchUsingAtomText(Lantlr/GrammarAtom;)V

    return-void

    .line 2297
    :cond_4
    instance-of v0, p1, Lantlr/WildcardElement;

    if-eqz v0, :cond_5

    .line 2298
    check-cast p1, Lantlr/WildcardElement;

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->gen(Lantlr/WildcardElement;)V

    :cond_5
    return-void
.end method

.method protected genMatch(Lantlr/collections/impl/BitSet;)V
    .locals 0

    return-void
.end method

.method protected genMatchUsingAtomText(Lantlr/GrammarAtom;)V
    .locals 4

    .line 2303
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2305
    :try_start_0
    invoke-virtual {p1}, Lantlr/GrammarAtom;->getLine()I

    move-result v1

    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2307
    const-string v1, ""

    .line 2308
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_0

    .line 2309
    const-string v1, "_t,"

    .line 2313
    :cond_0
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    const/4 v3, 0x3

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result v2

    if-ne v2, v3, :cond_2

    .line 2314
    :cond_1
    const-string v2, "_saveIndex=text.length();"

    invoke-virtual {p0, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2317
    :cond_2
    iget-boolean v2, p1, Lantlr/GrammarAtom;->not:Z

    if-eqz v2, :cond_3

    const-string v2, "matchNot("

    goto :goto_0

    :cond_3
    const-string v2, "match("

    :goto_0
    invoke-virtual {p0, v2}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    const/16 v2, -0x3e7

    .line 2318
    invoke-virtual {p0, v1, v2}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;I)V

    .line 2321
    iget-object v1, p1, Lantlr/GrammarAtom;->atomText:Ljava/lang/String;

    const-string v2, "EOF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2323
    const-string v1, "Token.EOF_TYPE"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_1

    .line 2326
    :cond_4
    iget-object v1, p1, Lantlr/GrammarAtom;->atomText:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2328
    :goto_1
    const-string v1, ");"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2330
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-eqz v1, :cond_6

    iget-boolean v1, p0, Lantlr/JavaCodeGenerator;->saveText:Z

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getAutoGenType()I

    move-result p1

    if-ne p1, v3, :cond_6

    .line 2331
    :cond_5
    const-string p1, "text.setLength(_saveIndex);"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2334
    :cond_6
    iput v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    iput v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method protected genMatchUsingAtomTokenType(Lantlr/GrammarAtom;)V
    .locals 3

    .line 2341
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_0

    .line 2342
    const-string v0, "_t,"

    goto :goto_0

    .line 2341
    :cond_0
    const-string v0, ""

    .line 2347
    :goto_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getType()I

    move-result v0

    invoke-direct {p0, v0}, Lantlr/JavaCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2350
    new-instance v1, Ljava/lang/StringBuffer;

    iget-boolean v2, p1, Lantlr/GrammarAtom;->not:Z

    if-eqz v2, :cond_1

    const-string v2, "matchNot("

    goto :goto_1

    :cond_1
    const-string v2, "match("

    :goto_1
    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getLine()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    return-void
.end method

.method public genNextToken()V
    .locals 15

    .line 2358
    const-string v0, "resetText();"

    const-string v1, "public"

    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v3, -0x3e7

    .line 2360
    :try_start_0
    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/4 v3, 0x0

    move v4, v3

    .line 2364
    :goto_0
    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v5}, Lantlr/collections/impl/Vector;->size()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "\t\tthrow new TokenStreamException(cse.getMessage());"

    const-string v7, "public Token nextToken() throws TokenStreamException {"

    const-string v8, "\t}"

    const-string v9, ""

    const-string v10, "}"

    if-ge v4, v5, :cond_f

    .line 2365
    :try_start_1
    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v5, v4}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lantlr/RuleSymbol;

    .line 2366
    invoke-virtual {v5}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v11

    if-eqz v11, :cond_e

    iget-object v5, v5, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 2388
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    const-string v11, "nextToken"

    invoke-static {v4, v5, v11}, Lantlr/MakeGrammar;->createNextTokenRule(Lantlr/Grammar;Lantlr/collections/impl/Vector;Ljava/lang/String;)Lantlr/RuleBlock;

    move-result-object v4

    .line 2390
    new-instance v5, Lantlr/RuleSymbol;

    const-string v11, "mnextToken"

    invoke-direct {v5, v11}, Lantlr/RuleSymbol;-><init>(Ljava/lang/String;)V

    .line 2391
    invoke-virtual {v5}, Lantlr/RuleSymbol;->setDefined()V

    .line 2392
    invoke-virtual {v5, v4}, Lantlr/RuleSymbol;->setBlock(Lantlr/RuleBlock;)V

    .line 2393
    const-string v11, "private"

    iput-object v11, v5, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    .line 2394
    iget-object v11, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v11, v5}, Lantlr/Grammar;->define(Lantlr/RuleSymbol;)V

    .line 2396
    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v5, v5, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v5, v4}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/AlternativeBlock;)Z

    .line 2400
    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v5, Lantlr/LexerGrammar;

    iget-boolean v5, v5, Lantlr/LexerGrammar;->filterMode:Z

    if-eqz v5, :cond_0

    .line 2401
    iget-object v5, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v5, Lantlr/LexerGrammar;

    iget-object v5, v5, Lantlr/LexerGrammar;->filterRule:Ljava/lang/String;

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    .line 2404
    :goto_1
    invoke-virtual {p0, v9}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2405
    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2406
    iget v7, p0, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v11, 0x1

    add-int/2addr v7, v11

    iput v7, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2407
    const-string v7, "Token theRetToken=null;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2408
    const-string v7, "tryAgain:"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2409
    const-string v7, "for (;;) {"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2410
    iget v7, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/2addr v7, v11

    iput v7, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2411
    const-string v7, "Token _token = null;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2412
    const-string v7, "int _ttype = Token.INVALID_TYPE;"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2413
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v7, Lantlr/LexerGrammar;

    iget-boolean v7, v7, Lantlr/LexerGrammar;->filterMode:Z

    if-eqz v7, :cond_4

    .line 2414
    const-string v7, "setCommitToPath(false);"

    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    if-eqz v5, :cond_4

    .line 2417
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-static {v5}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Lantlr/Grammar;->isDefined(Ljava/lang/String;)Z

    move-result v7

    .line 2421
    iget-object v12, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2417
    const-string v13, " does not exist in this lexer"

    const-string v14, "Filter rule "

    if-nez v7, :cond_1

    .line 2418
    :try_start_2
    iget-object v1, v12, Lantlr/Grammar;->antlrTool:Lantlr/Tool;

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_2

    .line 2421
    :cond_1
    invoke-static {v5}, Lantlr/CodeGenerator;->encodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v7

    check-cast v7, Lantlr/RuleSymbol;

    .line 2422
    invoke-virtual {v7}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v12

    if-nez v12, :cond_2

    .line 2423
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->antlrTool:Lantlr/Tool;

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_2

    .line 2425
    :cond_2
    iget-object v7, v7, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2426
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->antlrTool:Lantlr/Tool;

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, " must be protected"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lantlr/Tool;->error(Ljava/lang/String;)V

    .line 2429
    :cond_3
    :goto_2
    const-string v1, "int _m;"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2430
    const-string v1, "_m = mark();"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2433
    :cond_4
    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2435
    const-string v1, "try {   // for char stream error handling"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2436
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/2addr v1, v11

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2439
    const-string v1, "try {   // for lexical error handling"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2440
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/2addr v1, v11

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    move v1, v3

    .line 2443
    :goto_3
    invoke-virtual {v4}, Lantlr/RuleBlock;->getAlternatives()Lantlr/collections/impl/Vector;

    move-result-object v7

    invoke-virtual {v7}, Lantlr/collections/impl/Vector;->size()I

    move-result v7

    if-ge v1, v7, :cond_6

    .line 2444
    invoke-virtual {v4, v1}, Lantlr/RuleBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v7

    .line 2445
    iget-object v12, v7, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v12, v12, v11

    invoke-virtual {v12}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v12

    if-eqz v12, :cond_5

    .line 2447
    iget-object v7, v7, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    check-cast v7, Lantlr/RuleRefElement;

    .line 2448
    iget-object v7, v7, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-static {v7}, Lantlr/CodeGenerator;->decodeLexerRuleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2449
    iget-object v12, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v13, Ljava/lang/StringBuffer;

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    const-string v14, "public lexical rule "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v13, " is optional (can match \"nothing\")"

    invoke-virtual {v7, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Lantlr/Tool;->warning(Ljava/lang/String;)V

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 2454
    :cond_6
    const-string v1, "line.separator"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2455
    invoke-virtual {p0, v4, v3}, Lantlr/JavaCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/JavaBlockFinishingInfo;

    move-result-object v3

    .line 2456
    const-string v7, "if (LA(1)==EOF_CHAR) {uponEOF(); _returnToken = makeToken(Token.EOF_TYPE);}"

    .line 2457
    new-instance v12, Ljava/lang/StringBuffer;

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2458
    iget-object v12, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v12, Lantlr/LexerGrammar;

    iget-boolean v12, v12, Lantlr/LexerGrammar;->filterMode:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v13, "(false);}"

    const-string v14, "else {"

    if-eqz v12, :cond_8

    if-nez v5, :cond_7

    .line 2460
    :try_start_3
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v7, "else {consume(); continue tryAgain;}"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_4

    .line 2463
    :cond_7
    new-instance v12, Ljava/lang/StringBuffer;

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\tcommit();"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\ttry {m"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\tcatch(RecognitionException e) {"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\t\t// catastrophic failure"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\t\treportError(e);"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\t\tconsume();"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\t}"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v12, "\t\t\t\t\tcontinue tryAgain;"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v7, "\t\t\t\t}"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 2476
    :cond_8
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v7, p0, Lantlr/JavaCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2478
    :goto_4
    invoke-virtual {v4}, Lantlr/RuleBlock;->getLine()I

    move-result v7

    invoke-direct {p0, v3, v1, v7}, Lantlr/JavaCodeGenerator;->genBlockFinish(Lantlr/JavaBlockFinishingInfo;Ljava/lang/String;I)V

    .line 2481
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v1, Lantlr/LexerGrammar;

    iget-boolean v1, v1, Lantlr/LexerGrammar;->filterMode:Z

    if-eqz v1, :cond_9

    if-eqz v5, :cond_9

    .line 2482
    const-string v1, "commit();"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2488
    :cond_9
    const-string v1, "if ( _returnToken==null ) continue tryAgain; // found SKIP token"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2489
    const-string v1, "_ttype = _returnToken.getType();"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2490
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v1, Lantlr/LexerGrammar;

    invoke-virtual {v1}, Lantlr/LexerGrammar;->getTestLiterals()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 2491
    invoke-direct {p0}, Lantlr/JavaCodeGenerator;->genLiteralsTest()V

    .line 2495
    :cond_a
    const-string v1, "_returnToken.setType(_ttype);"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2496
    const-string v1, "return _returnToken;"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2499
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v1, v11

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2500
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2501
    const-string v1, "catch (RecognitionException e) {"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2502
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/2addr v1, v11

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2503
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    check-cast v1, Lantlr/LexerGrammar;

    iget-boolean v1, v1, Lantlr/LexerGrammar;->filterMode:Z

    if-eqz v1, :cond_c

    if-nez v5, :cond_b

    .line 2505
    const-string v0, "if ( !getCommitToPath() ) {consume(); continue tryAgain;}"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 2508
    :cond_b
    const-string v1, "if ( !getCommitToPath() ) {"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2509
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/2addr v1, v11

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2510
    const-string v1, "rewind(_m);"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2511
    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2512
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "try {m"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2513
    const-string v0, "catch(RecognitionException ee) {"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2514
    const-string v0, "\t// horrendous failure: error in filter rule"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2515
    const-string v0, "\treportError(ee);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2516
    const-string v0, "\tconsume();"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2517
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2518
    const-string v0, "continue tryAgain;"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2519
    iget v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v0, v11

    iput v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2520
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2523
    :cond_c
    :goto_5
    invoke-virtual {v4}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 2524
    const-string v0, "reportError(e);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2525
    const-string v0, "consume();"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_6

    .line 2529
    :cond_d
    const-string v0, "throw new TokenStreamRecognitionException(e);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2531
    :goto_6
    iget v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v0, v11

    iput v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2532
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2535
    iget v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v0, v11

    iput v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2536
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2537
    const-string v0, "catch (CharStreamException cse) {"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2538
    const-string v0, "\tif ( cse instanceof CharStreamIOException ) {"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2539
    const-string v0, "\t\tthrow new TokenStreamIOException(((CharStreamIOException)cse).io);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2540
    invoke-virtual {p0, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2541
    const-string v0, "\telse {"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2542
    invoke-virtual {p0, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2543
    invoke-virtual {p0, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2544
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2547
    iget v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v0, v11

    iput v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2548
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2551
    iget v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v0, v11

    iput v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2552
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2553
    invoke-virtual {p0, v9}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_7

    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 2372
    :cond_f
    invoke-virtual {p0, v9}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2373
    invoke-virtual {p0, v7}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2374
    const-string v0, "\ttry {uponEOF();}"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2375
    const-string v0, "\tcatch(CharStreamIOException csioe) {"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2376
    const-string v0, "\t\tthrow new TokenStreamIOException(csioe.io);"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2377
    invoke-virtual {p0, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2378
    const-string v0, "\tcatch(CharStreamException cse) {"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2379
    invoke-virtual {p0, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2380
    invoke-virtual {p0, v8}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2381
    const-string v0, "\treturn new CommonToken(Token.EOF_TYPE, \"\");"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2382
    invoke-virtual {p0, v10}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2383
    invoke-virtual {p0, v9}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2555
    :goto_7
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception v0

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
.end method

.method public genRule(Lantlr/RuleSymbol;ZI)V
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p3

    const-string v3, "recover(ex,"

    const-string v4, "return "

    const-string v5, "returnAST = "

    const-string v6, "catch ("

    const-string v7, "_ttype = "

    const-string v8, "user-defined throws spec not allowed (yet) for lexer rule "

    const-string v9, ", "

    const-string v10, " throws "

    const/4 v11, 0x1

    .line 2576
    iput v11, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2578
    iget-boolean v12, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z

    const-string v13, ")"

    if-eqz v12, :cond_0

    sget-object v12, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuffer;

    const-string v15, "genRule("

    invoke-direct {v14, v15}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2579
    :cond_0
    invoke-virtual {v0}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v12

    if-nez v12, :cond_1

    .line 2580
    iget-object v1, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "undefined rule: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/Tool;->error(Ljava/lang/String;)V

    return-void

    .line 2585
    :cond_1
    invoke-virtual {v0}, Lantlr/RuleSymbol;->getBlock()Lantlr/RuleBlock;

    move-result-object v12

    .line 2587
    iget v14, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2589
    :try_start_0
    invoke-virtual {v12}, Lantlr/RuleBlock;->getLine()I

    move-result v15

    iput v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2590
    iput-object v12, v1, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    .line 2591
    invoke-virtual {v0}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v1, Lantlr/JavaCodeGenerator;->currentASTResult:Ljava/lang/String;

    .line 2594
    iget-object v15, v1, Lantlr/JavaCodeGenerator;->declaredASTVariables:Ljava/util/Hashtable;

    invoke-virtual {v15}, Ljava/util/Hashtable;->clear()V

    .line 2597
    iget-boolean v15, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    move/from16 p2, v11

    if-eqz v15, :cond_2

    .line 2598
    invoke-virtual {v12}, Lantlr/RuleBlock;->getAutoGen()Z

    move-result v16

    if-eqz v16, :cond_2

    move/from16 v11, p2

    goto :goto_0

    :cond_2
    const/4 v11, 0x0

    :goto_0
    iput-boolean v11, v1, Lantlr/JavaCodeGenerator;->genAST:Z

    .line 2601
    invoke-virtual {v12}, Lantlr/RuleBlock;->getAutoGen()Z

    move-result v11

    iput-boolean v11, v1, Lantlr/JavaCodeGenerator;->saveText:Z

    .line 2604
    iget-object v11, v0, Lantlr/RuleSymbol;->comment:Ljava/lang/String;

    if-eqz v11, :cond_3

    .line 2605
    iget-object v11, v0, Lantlr/RuleSymbol;->comment:Ljava/lang/String;

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2609
    :cond_3
    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11}, Ljava/lang/StringBuffer;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move/from16 v17, v14

    :try_start_1
    iget-object v14, v0, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    const-string v14, " final "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 2612
    iget-object v11, v12, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v14, " "

    if-eqz v11, :cond_4

    .line 2614
    :try_start_2
    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11}, Ljava/lang/StringBuffer;-><init>()V

    move/from16 v18, v15

    iget-object v15, v12, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    move-object/from16 v19, v4

    invoke-virtual {v12}, Lantlr/RuleBlock;->getLine()I

    move-result v4

    invoke-virtual {v12}, Lantlr/RuleBlock;->getColumn()I

    move-result v0

    invoke-virtual {v1, v15, v4, v0}, Lantlr/JavaCodeGenerator;->extractTypeOfAction(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object/from16 v19, v4

    move/from16 v18, v15

    .line 2618
    const-string v0, "void "

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2622
    :goto_1
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v4, "("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2625
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->commonExtraParams:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2626
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->commonExtraParams:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v12, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 2627
    const-string v0, ","

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2631
    :cond_5
    iget-object v0, v12, Lantlr/RuleBlock;->argAction:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v4, ""

    if-eqz v0, :cond_6

    .line 2633
    :try_start_3
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2634
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2635
    iget-object v0, v12, Lantlr/RuleBlock;->argAction:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2636
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2637
    invoke-virtual {v1, v13}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_2

    .line 2641
    :cond_6
    invoke-virtual {v1, v13}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2645
    :goto_2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v10, v1, Lantlr/JavaCodeGenerator;->exceptionThrown:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2646
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/ParserGrammar;

    if-eqz v0, :cond_7

    .line 2647
    const-string v0, ", TokenStreamException"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_3

    .line 2649
    :cond_7
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_8

    .line 2650
    const-string v0, ", CharStreamException, TokenStreamException"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2653
    :cond_8
    :goto_3
    iget-object v0, v12, Lantlr/RuleBlock;->throwsSpec:Ljava/lang/String;

    if-eqz v0, :cond_a

    .line 2654
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_9

    .line 2655
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v8, v12, Lantlr/RuleBlock;->ruleName:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_4

    .line 2658
    :cond_9
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v8, v12, Lantlr/RuleBlock;->throwsSpec:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 2662
    :cond_a
    :goto_4
    const-string v0, " {"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 2663
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2666
    iget-object v0, v12, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v8, ";"

    if-eqz v0, :cond_b

    .line 2667
    :try_start_4
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v9, v12, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2670
    :cond_b
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->commonLocalVars:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2672
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->traceRules:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v9, "\",_t);"

    const-string v10, "\");"

    if-eqz v0, :cond_d

    .line 2673
    :try_start_5
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v11, "traceIn(\""

    if-eqz v0, :cond_c

    .line 2674
    :try_start_6
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_5

    .line 2677
    :cond_c
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2681
    :cond_d
    :goto_5
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_f

    .line 2684
    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v11, "mEOF"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 2685
    const-string v0, "_ttype = Token.EOF_TYPE;"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_6

    .line 2687
    :cond_e
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v7

    move/from16 v11, p2

    invoke-virtual {v7, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2688
    :goto_6
    const-string v0, "int _saveIndex;"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2698
    :cond_f
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const-string v7, ",_ttype);"

    const-string v11, ",0);"

    if-eqz v0, :cond_11

    .line 2699
    :try_start_7
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/ParserGrammar;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    const-string v13, "fireEnterRule("

    if-eqz v0, :cond_10

    .line 2700
    :try_start_8
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v13}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_7

    .line 2701
    :cond_10
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/LexerGrammar;

    if-eqz v0, :cond_11

    .line 2702
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v13}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2705
    :cond_11
    :goto_7
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->debuggingOutput:Z

    if-nez v0, :cond_12

    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->traceRules:Z

    if-eqz v0, :cond_13

    .line 2706
    :cond_12
    const-string v0, "try { // debugging"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2707
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    add-int/2addr v0, v13

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2711
    :cond_13
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_14

    .line 2713
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v13, v1, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v13, "_AST_in = (_t == ASTNULL) ? null : ("

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v13, v1, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v13, ")_t;"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v13, -0x3e7

    invoke-virtual {v1, v0, v13}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 2715
    :cond_14
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_15

    .line 2717
    const-string v0, "returnAST = null;"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2720
    const-string v0, "ASTPair currentAST = new ASTPair();"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2722
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v13, v1, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v13, "_AST = null;"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2725
    :cond_15
    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->genBlockPreamble(Lantlr/AlternativeBlock;)V

    .line 2726
    invoke-virtual {v1, v12}, Lantlr/JavaCodeGenerator;->genBlockInitAction(Lantlr/AlternativeBlock;)V

    .line 2727
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2730
    invoke-virtual {v12, v4}, Lantlr/RuleBlock;->findExceptionSpec(Ljava/lang/String;)Lantlr/ExceptionSpec;

    move-result-object v0

    if-nez v0, :cond_16

    .line 2733
    invoke-virtual {v12}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v13

    if-nez v13, :cond_16

    const/4 v14, 0x1

    goto :goto_8

    .line 2734
    :cond_16
    const-string v13, "try {      // for error handling"

    invoke-virtual {v1, v13}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2735
    iget v13, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v14, 0x1

    add-int/2addr v13, v14

    iput v13, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2739
    :goto_8
    iget-object v13, v12, Lantlr/RuleBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v13}, Lantlr/collections/impl/Vector;->size()I

    move-result v13

    if-ne v13, v14, :cond_19

    const/4 v13, 0x0

    .line 2741
    invoke-virtual {v12, v13}, Lantlr/RuleBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v13

    .line 2742
    iget-object v14, v13, Lantlr/Alternative;->semPred:Ljava/lang/String;

    if-eqz v14, :cond_17

    .line 2744
    iget-object v15, v1, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    iget v15, v15, Lantlr/RuleBlock;->line:I

    invoke-virtual {v1, v14, v15}, Lantlr/JavaCodeGenerator;->genSemPred(Ljava/lang/String;I)V

    .line 2745
    :cond_17
    iget-object v14, v13, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    if-eqz v14, :cond_18

    .line 2746
    iget-object v14, v1, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v15, "Syntactic predicate ignored for single alternative"

    move-object/from16 v20, v4

    iget-object v4, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v4}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v21, v10

    iget-object v10, v13, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v10}, Lantlr/SynPredBlock;->getLine()I

    move-result v10

    move-object/from16 v22, v9

    iget-object v9, v13, Lantlr/Alternative;->synPred:Lantlr/SynPredBlock;

    invoke-virtual {v9}, Lantlr/SynPredBlock;->getColumn()I

    move-result v9

    invoke-virtual {v14, v15, v4, v10, v9}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_9

    :cond_18
    move-object/from16 v20, v4

    move-object/from16 v22, v9

    move-object/from16 v21, v10

    .line 2753
    :goto_9
    invoke-virtual {v1, v13, v12}, Lantlr/JavaCodeGenerator;->genAlt(Lantlr/Alternative;Lantlr/AlternativeBlock;)V

    goto :goto_a

    :cond_19
    move-object/from16 v20, v4

    move-object/from16 v22, v9

    move-object/from16 v21, v10

    .line 2757
    iget-object v4, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v4, v12}, Lantlr/LLkGrammarAnalyzer;->deterministic(Lantlr/AlternativeBlock;)Z

    const/4 v13, 0x0

    .line 2759
    invoke-virtual {v1, v12, v13}, Lantlr/JavaCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;Z)Lantlr/JavaBlockFinishingInfo;

    move-result-object v4

    .line 2760
    iget-object v9, v1, Lantlr/JavaCodeGenerator;->throwNoViable:Ljava/lang/String;

    invoke-virtual {v12}, Lantlr/RuleBlock;->getLine()I

    move-result v10

    invoke-direct {v1, v4, v9, v10}, Lantlr/JavaCodeGenerator;->genBlockFinish(Lantlr/JavaBlockFinishingInfo;Ljava/lang/String;I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 2764
    :goto_a
    const-string v4, "}"

    if-nez v0, :cond_1a

    :try_start_9
    invoke-virtual {v12}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v9

    if-eqz v9, :cond_1b

    .line 2766
    :cond_1a
    iget v9, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    sub-int/2addr v9, v13

    iput v9, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2767
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    :cond_1b
    if-eqz v0, :cond_1c

    .line 2772
    invoke-direct {v1, v0}, Lantlr/JavaCodeGenerator;->genErrorHandler(Lantlr/ExceptionSpec;)V

    goto/16 :goto_c

    .line 2774
    :cond_1c
    invoke-virtual {v12}, Lantlr/RuleBlock;->getDefaultErrorHandler()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 2776
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lantlr/JavaCodeGenerator;->exceptionThrown:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v6, " ex) {"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2777
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    add-int/2addr v0, v13

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2779
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v0, :cond_1d

    .line 2780
    const-string v0, "if (inputState.guessing==0) {"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2781
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    add-int/2addr v0, v13

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2783
    :cond_1d
    const-string v0, "reportError(ex);"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2784
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-nez v0, :cond_1e

    .line 2786
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    iget-object v6, v12, Lantlr/RuleBlock;->endNode:Lantlr/RuleEndElement;

    const/4 v13, 0x1

    invoke-interface {v0, v13, v6}, Lantlr/LLkGrammarAnalyzer;->FOLLOW(ILantlr/RuleEndElement;)Lantlr/Lookahead;

    move-result-object v0

    .line 2787
    iget-object v0, v0, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->markBitsetForGen(Lantlr/collections/impl/BitSet;)I

    move-result v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->getBitsetName(I)Ljava/lang/String;

    move-result-object v0

    .line 2788
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, ");"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_b

    .line 2792
    :cond_1e
    const-string v0, "if (_t!=null) {_t = _t.getNextSibling();}"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2794
    :goto_b
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->hasSyntacticPredicate:Z

    if-eqz v0, :cond_1f

    .line 2795
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    sub-int/2addr v0, v13

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2797
    const-string v0, "} else {"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2798
    const-string v0, "  throw ex;"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2799
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2802
    :cond_1f
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    sub-int/2addr v0, v13

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2803
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2807
    :cond_20
    :goto_c
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    if-eqz v0, :cond_21

    .line 2808
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, "_AST;"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2812
    :cond_21
    iget-object v0, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    if-eqz v0, :cond_22

    .line 2813
    const-string v0, "_retTree = _t;"

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2817
    :cond_22
    invoke-virtual {v12}, Lantlr/RuleBlock;->getTestLiterals()Z

    move-result v0

    if-eqz v0, :cond_24

    move-object/from16 v0, p1

    .line 2818
    iget-object v3, v0, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    const-string v5, "protected"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 2819
    invoke-direct {v1}, Lantlr/JavaCodeGenerator;->genLiteralsTestForPartialToken()V

    goto :goto_d

    .line 2822
    :cond_23
    invoke-direct {v1}, Lantlr/JavaCodeGenerator;->genLiteralsTest()V

    goto :goto_d

    :cond_24
    move-object/from16 v0, p1

    .line 2827
    :goto_d
    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v3, v3, Lantlr/LexerGrammar;

    if-eqz v3, :cond_25

    .line 2828
    const-string v3, "if ( _createToken && _token==null && _ttype!=Token.SKIP ) {"

    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2829
    const-string v3, "\t_token = makeToken(_ttype);"

    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2830
    const-string v3, "\t_token.setText(new String(text.getBuffer(), _begin, text.length()-_begin));"

    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2831
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2832
    const-string v3, "_returnToken = _token;"

    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2836
    :cond_25
    iget-object v3, v12, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    if-eqz v3, :cond_26

    .line 2837
    new-instance v3, Ljava/lang/StringBuffer;

    move-object/from16 v5, v19

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v5, v12, Lantlr/RuleBlock;->returnAction:Ljava/lang/String;

    invoke-virtual {v12}, Lantlr/RuleBlock;->getLine()I

    move-result v6

    invoke-virtual {v12}, Lantlr/RuleBlock;->getColumn()I

    move-result v9

    invoke-virtual {v1, v5, v6, v9}, Lantlr/JavaCodeGenerator;->extractIdOfAction(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2840
    :cond_26
    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->debuggingOutput:Z

    if-nez v3, :cond_27

    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->traceRules:Z

    if-nez v3, :cond_27

    const/4 v13, 0x1

    goto/16 :goto_10

    .line 2841
    :cond_27
    iget v3, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    sub-int/2addr v3, v13

    iput v3, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2842
    const-string v3, "} finally { // debugging"

    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2843
    iget v3, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/2addr v3, v13

    iput v3, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2846
    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v3, v3, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v3, :cond_29

    .line 2847
    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v3, v3, Lantlr/ParserGrammar;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    const-string v5, "fireExitRule("

    if-eqz v3, :cond_28

    .line 2848
    :try_start_a
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_e

    .line 2849
    :cond_28
    iget-object v3, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v3, v3, Lantlr/LexerGrammar;

    if-eqz v3, :cond_29

    .line 2850
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2852
    :cond_29
    :goto_e
    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->traceRules:Z

    if-eqz v2, :cond_2b

    .line 2853
    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    const-string v3, "traceOut(\""

    if-eqz v2, :cond_2a

    .line 2854
    :try_start_b
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    move-object/from16 v2, v22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_f

    .line 2857
    :cond_2a
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    move-object/from16 v2, v21

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2861
    :cond_2b
    :goto_f
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v13, 0x1

    sub-int/2addr v0, v13

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2862
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2865
    :goto_10
    iget v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v0, v13

    iput v0, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2866
    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    move-object/from16 v0, v20

    .line 2867
    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    move/from16 v0, v18

    .line 2870
    iput-boolean v0, v1, Lantlr/JavaCodeGenerator;->genAST:Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move/from16 v2, v17

    .line 2875
    iput v2, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception v0

    move/from16 v2, v17

    goto :goto_11

    :catchall_1
    move-exception v0

    move v2, v14

    :goto_11
    iput v2, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
.end method

.method protected genSemPred(Ljava/lang/String;I)V
    .locals 3

    .line 2945
    new-instance v0, Lantlr/ActionTransInfo;

    invoke-direct {v0}, Lantlr/ActionTransInfo;-><init>()V

    .line 2946
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0, p1, p2, v1, v0}, Lantlr/JavaCodeGenerator;->processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object p1

    .line 2948
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {v0, p1}, Lantlr/CharFormatter;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2952
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v1, v1, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/ParserGrammar;

    if-nez v1, :cond_0

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-eqz v1, :cond_1

    .line 2953
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "fireSemanticPredicateEvaluated(antlr.debug.SemanticPredicateEvent.VALIDATING,"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->addSemPred(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2955
    :cond_1
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "if (!("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, "))"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 2956
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v1, "  throw new SemanticException(\""

    invoke-direct {p1, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "\");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    return-void
.end method

.method protected genSemPredMap()V
    .locals 4

    .line 2963
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->semPreds:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 2964
    const-string v1, "private String _semPredNames[] = {"

    const/16 v2, -0x3e7

    invoke-virtual {p0, v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    .line 2965
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2966
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, "\""

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, "\","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    goto :goto_0

    .line 2967
    :cond_0
    const-string v0, "};"

    invoke-virtual {p0, v0, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    return-void
.end method

.method protected genSynPred(Lantlr/SynPredBlock;Ljava/lang/String;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 2971
    const-string v2, " = false;"

    const-string v3, "}"

    .line 0
    const-string v4, "if ( synPredMatched"

    const-string v5, "if (synPredMatched"

    const-string v6, "_t = __t"

    const-string v7, "rewind(_m"

    const-string v8, "synPredMatched"

    const-string v9, "catch ("

    const-string v10, "AST __t"

    const-string v11, "int _m"

    const-string v12, "if ("

    const-string v13, "gen=>("

    const-string v14, "boolean synPredMatched"

    .line 2971
    iget v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    move/from16 v16, v15

    .line 2973
    :try_start_0
    invoke-virtual {v0}, Lantlr/SynPredBlock;->getLine()I

    move-result v15

    iput v15, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 2974
    iget-boolean v15, v1, Lantlr/JavaCodeGenerator;->DEBUG_CODE_GENERATOR:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move/from16 v17, v15

    const-string v15, ")"

    if-eqz v17, :cond_0

    move-object/from16 v17, v4

    :try_start_1
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v18, v5

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v13}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object/from16 v17, v4

    move-object/from16 v18, v5

    .line 2977
    :goto_0
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v14}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2980
    iget-object v4, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/TreeWalkerGrammar;

    if-eqz v4, :cond_1

    .line 2981
    const-string v4, "if (_t==null) _t=ASTNULL;"

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2985
    :cond_1
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v12}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    move-object/from16 v5, p2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, ") {"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2986
    iget v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 2989
    iget-object v4, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/TreeWalkerGrammar;

    if-eqz v4, :cond_2

    .line 2990
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " = _t;"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 2993
    :cond_2
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " = mark();"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2997
    :goto_1
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " = true;"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 2998
    const-string v4, "inputState.guessing++;"

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3001
    iget-object v4, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v4, v4, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v4, :cond_4

    iget-object v4, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/ParserGrammar;

    if-nez v4, :cond_3

    iget-object v4, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v4, v4, Lantlr/LexerGrammar;

    if-eqz v4, :cond_4

    .line 3003
    :cond_3
    const-string v4, "fireSyntacticPredicateStarted();"

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3006
    :cond_4
    iget v4, v1, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v1, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    .line 3007
    const-string v4, "try {"

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3008
    iget v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3009
    invoke-virtual/range {p0 .. p1}, Lantlr/JavaCodeGenerator;->gen(Lantlr/AlternativeBlock;)V

    .line 3010
    iget v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3012
    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3013
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v5, v1, Lantlr/JavaCodeGenerator;->exceptionThrown:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, " pe) {"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3014
    iget v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3015
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3017
    iget v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3018
    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3021
    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/TreeWalkerGrammar;

    if-eqz v2, :cond_5

    .line 3022
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, ";"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 3025
    :cond_5
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, ");"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3028
    :goto_2
    const-string v2, "inputState.guessing--;"

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    .line 3031
    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v2, v2, Lantlr/Grammar;->debuggingOutput:Z

    if-eqz v2, :cond_7

    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/ParserGrammar;

    if-nez v2, :cond_6

    iget-object v2, v1, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v2, v2, Lantlr/LexerGrammar;

    if-eqz v2, :cond_7

    .line 3033
    :cond_6
    new-instance v2, Ljava/lang/StringBuffer;

    move-object/from16 v4, v18

    invoke-direct {v2, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3034
    const-string v2, "  fireSyntacticPredicateSucceeded();"

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3035
    const-string v2, "else"

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3036
    const-string v2, "  fireSyntacticPredicateFailed();"

    invoke-virtual {v1, v2}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3039
    :cond_7
    iget v2, v1, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lantlr/JavaCodeGenerator;->syntacticPredLevel:I

    .line 3040
    iget v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3043
    invoke-virtual {v1, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3046
    new-instance v2, Ljava/lang/StringBuffer;

    move-object/from16 v3, v17

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget v0, v0, Lantlr/SynPredBlock;->ID:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, " ) {"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move/from16 v2, v16

    .line 3048
    iput v2, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception v0

    move/from16 v2, v16

    iput v2, v1, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
.end method

.method protected genTokenASTNodeMap()V
    .locals 9

    .line 3103
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v1, -0x3e7

    .line 3105
    :try_start_0
    iput v1, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 3106
    const-string v1, ""

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3107
    const-string v1, "protected void buildTokenTypeASTClassMap() {"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3110
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3114
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v1}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    .line 3115
    :goto_0
    invoke-virtual {v1}, Lantlr/collections/impl/Vector;->size()I

    move-result v6

    if-ge v3, v6, :cond_2

    .line 3116
    invoke-virtual {v1, v3}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_1

    .line 3118
    iget-object v7, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v7, v7, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v7, v6}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 3119
    invoke-virtual {v6}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1

    add-int/lit8 v4, v4, 0x1

    if-nez v5, :cond_0

    .line 3123
    const-string v5, "tokenTypeToASTClassMap = new Hashtable();"

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    move v5, v2

    .line 3126
    :cond_0
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "tokenTypeToASTClassMap.put(new Integer("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v6}, Lantlr/TokenSymbol;->getTokenType()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, "), "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v6}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, ".class);"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-nez v4, :cond_3

    .line 3133
    const-string v1, "tokenTypeToASTClassMap=null;"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3135
    :cond_3
    iget v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    sub-int/2addr v1, v2

    iput v1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3136
    const-string v1, "};"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3138
    iput v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception v1

    iput v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v1
.end method

.method public genTokenStrings()V
    .locals 8

    .line 3061
    const-string v0, ""

    const-string v1, "\""

    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v3, -0x3e7

    .line 3063
    :try_start_0
    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 3066
    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3067
    const-string v3, "public static final String[] _tokenNames = {"

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3068
    iget v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3072
    iget-object v3, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v3, v3, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v3}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object v3

    const/4 v4, 0x0

    .line 3073
    :goto_0
    invoke-virtual {v3}, Lantlr/collections/impl/Vector;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 3074
    invoke-virtual {v3, v4}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3075
    const-string v6, "<"

    if-nez v5, :cond_0

    .line 3076
    :try_start_1
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v7, ">"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    .line 3078
    :cond_0
    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 3079
    iget-object v6, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v6, v6, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v6, v5}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 3080
    invoke-virtual {v6}, Lantlr/TokenSymbol;->getParaphrase()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 3081
    invoke-virtual {v6}, Lantlr/TokenSymbol;->getParaphrase()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1, v1}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3084
    :cond_1
    iget-object v6, p0, Lantlr/JavaCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    invoke-interface {v6, v5}, Lantlr/CharFormatter;->literalString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;)V

    .line 3085
    invoke-virtual {v3}, Lantlr/collections/impl/Vector;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-eq v4, v5, :cond_2

    .line 3086
    const-string v5, ","

    invoke-virtual {p0, v5}, Lantlr/JavaCodeGenerator;->_print(Ljava/lang/String;)V

    .line 3088
    :cond_2
    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->_println(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 3092
    :cond_3
    iget v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3093
    const-string v0, "};"

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3095
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception v0

    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw v0
.end method

.method protected genTokenTypes(Lantlr/TokenManager;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3144
    const-string v0, ""

    .line 0
    const-string v1, "public interface "

    .line 3144
    iget v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    const/16 v3, -0x3e7

    .line 3146
    :try_start_0
    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 3150
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v4

    iget-object v5, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    invoke-interface {p1}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    sget-object v7, Lantlr/JavaCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Lantlr/JavaCodeGeneratorPrintWriterManager;->setupOutput(Lantlr/Tool;Ljava/lang/String;)Ljava/io/PrintWriter;

    move-result-object v4

    iput-object v4, p0, Lantlr/JavaCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    const/4 v4, 0x0

    .line 3152
    iput v4, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3155
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->genHeader()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3158
    :try_start_1
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v4, v0}, Lantlr/DefineGrammarSymbols;->getHeaderActionLine(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 3159
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    invoke-virtual {v4, v0}, Lantlr/DefineGrammarSymbols;->getHeaderAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3161
    :try_start_2
    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    .line 3166
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget-object v1, Lantlr/JavaCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3167
    iget v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3170
    invoke-interface {p1}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object v0

    .line 3173
    const-string v1, "int EOF = 1;"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3174
    const-string v1, "int NULL_TREE_LOOKAHEAD = 3;"

    invoke-virtual {p0, v1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    const/4 v1, 0x4

    .line 3176
    :goto_0
    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v3

    if-ge v1, v3, :cond_5

    .line 3177
    invoke-virtual {v0, v1}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 3179
    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v5, ";"

    const-string v6, "int "

    const-string v7, " = "

    if-eqz v4, :cond_3

    .line 3181
    :try_start_3
    invoke-interface {p1, v3}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v4

    check-cast v4, Lantlr/StringLiteralSymbol;

    if-nez v4, :cond_0

    .line 3183
    iget-object v4, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "String literal "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v5, " not in symbol table"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 3185
    :cond_0
    iget-object v8, v4, Lantlr/StringLiteralSymbol;->label:Ljava/lang/String;

    if-eqz v8, :cond_1

    .line 3186
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget-object v4, v4, Lantlr/StringLiteralSymbol;->label:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 3189
    :cond_1
    invoke-direct {p0, v3}, Lantlr/JavaCodeGenerator;->mangleLiteral(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 3192
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3194
    iput-object v8, v4, Lantlr/StringLiteralSymbol;->label:Ljava/lang/String;

    goto :goto_1

    .line 3197
    :cond_2
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "// "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 3201
    :cond_3
    const-string v4, "<"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 3202
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 3208
    :cond_5
    iget p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/JavaCodeGenerator;->tabs:I

    .line 3209
    const-string p1, "}"

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;)V

    .line 3212
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p1

    invoke-interface {p1}, Lantlr/JavaCodeGeneratorPrintWriterManager;->finishOutput()V

    .line 3213
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->exitIfError()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 3215
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    return-void

    :catchall_0
    move-exception p1

    .line 3161
    :try_start_4
    iput v3, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    .line 3215
    iput v2, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    throw p1
.end method

.method public getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 3243
    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3245
    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "("

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/GrammarAtom;->getASTNodeType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, ")astFactory.create("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p2, ",\""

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

    .line 3250
    :cond_0
    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->getASTCreateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getASTCreateString(Lantlr/collections/impl/Vector;)Ljava/lang/String;
    .locals 4

    .line 3223
    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 3224
    const-string p0, ""

    return-object p0

    .line 3226
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 3227
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v1, ")astFactory.make( (new ASTArray("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v1, "))"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p0, 0x0

    .line 3230
    :goto_0
    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    const-string v2, ")"

    if-ge p0, v1, :cond_1

    .line 3231
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, ".add("

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 3233
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3234
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getASTCreateString(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 3264
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 3268
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x2c

    if-ge v2, v4, :cond_2

    .line 3269
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    .line 3274
    const-string v4, ")"

    const-string v6, ")astFactory.create("

    const-string v7, "("

    if-ge v3, v2, :cond_7

    .line 3275
    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 3276
    invoke-virtual {p1, v5}, Ljava/lang/String;->lastIndexOf(I)I

    if-lez v3, :cond_3

    .line 3279
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    move-object v1, p1

    .line 3282
    :goto_1
    iget-object v2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v2, v1}, Lantlr/TokenManager;->getTokenSymbol(Ljava/lang/String;)Lantlr/TokenSymbol;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 3284
    invoke-virtual {v1}, Lantlr/TokenSymbol;->getASTNodeType()Ljava/lang/String;

    move-result-object v1

    if-nez v3, :cond_4

    .line 3289
    const-string v0, ",\"\""

    :cond_4
    if-eqz v1, :cond_5

    .line 3292
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, ",\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, "\")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3298
    :cond_5
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    const-string v1, "AST"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 3299
    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "astFactory.create("

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3301
    :cond_6
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3305
    :cond_7
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lantlr/JavaCodeGenerator;->labeledElementASTType:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getLookaheadTestExpression(Lantlr/Alternative;I)Ljava/lang/String;
    .locals 2

    .line 3340
    iget v0, p1, Lantlr/Alternative;->lookaheadDepth:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 3344
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v0, v0, Lantlr/Grammar;->maxk:I

    :cond_0
    if-nez p2, :cond_1

    .line 3350
    const-string p0, "( true )"

    return-object p0

    .line 3353
    :cond_1
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v1, "("

    invoke-direct {p2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    invoke-virtual {p0, p1, v0}, Lantlr/JavaCodeGenerator;->getLookaheadTestExpression([Lantlr/Lookahead;I)Ljava/lang/String;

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

    .line 3309
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 3312
    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    if-gt v1, p2, :cond_2

    .line 3314
    aget-object v3, p1, v1

    iget-object v3, v3, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    if-nez v2, :cond_0

    .line 3316
    const-string v2, ") && ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3323
    :cond_0
    aget-object v2, p1, v1

    invoke-virtual {v2}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3324
    const-string v2, "true"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 3327
    :cond_1
    invoke-virtual {p0, v1, v3}, Lantlr/JavaCodeGenerator;->getLookaheadTestTerm(ILantlr/collections/impl/BitSet;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    goto :goto_0

    .line 3330
    :cond_2
    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3332
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getLookaheadTestTerm(ILantlr/collections/impl/BitSet;)Ljava/lang/String;
    .locals 4

    .line 3366
    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object v0

    .line 3369
    invoke-virtual {p2}, Lantlr/collections/impl/BitSet;->toArray()[I

    move-result-object v1

    .line 3370
    invoke-static {v1}, Lantlr/JavaCodeGenerator;->elementsAreRange([I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3371
    invoke-virtual {p0, p1, v1}, Lantlr/JavaCodeGenerator;->getRangeExpression(I[I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3376
    :cond_0
    invoke-virtual {p2}, Lantlr/collections/impl/BitSet;->degree()I

    move-result p1

    if-nez p1, :cond_1

    .line 3378
    const-string p0, "true"

    return-object p0

    .line 3381
    :cond_1
    iget v2, p0, Lantlr/JavaCodeGenerator;->bitsetTestThreshold:I

    if-lt p1, v2, :cond_2

    .line 3382
    invoke-virtual {p0, p2}, Lantlr/JavaCodeGenerator;->markBitsetForGen(Lantlr/collections/impl/BitSet;)I

    move-result p1

    .line 3383
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, p1}, Lantlr/JavaCodeGenerator;->getBitsetName(I)Ljava/lang/String;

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

    .line 3387
    :cond_2
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 p2, 0x0

    .line 3388
    :goto_0
    array-length v2, v1

    if-ge p2, v2, :cond_4

    .line 3390
    aget v2, v1, p2

    invoke-direct {p0, v2}, Lantlr/JavaCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v2

    if-lez p2, :cond_3

    .line 3393
    const-string v3, "||"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3394
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3395
    const-string v3, "=="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 3396
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 3398
    :cond_4
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;
    .locals 1

    .line 3728
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->printWriterManager:Lantlr/JavaCodeGeneratorPrintWriterManager;

    if-nez v0, :cond_0

    .line 3729
    new-instance v0, Lantlr/DefaultJavaCodeGeneratorPrintWriterManager;

    invoke-direct {v0}, Lantlr/DefaultJavaCodeGeneratorPrintWriterManager;-><init>()V

    iput-object v0, p0, Lantlr/JavaCodeGenerator;->printWriterManager:Lantlr/JavaCodeGeneratorPrintWriterManager;

    .line 3730
    :cond_0
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->printWriterManager:Lantlr/JavaCodeGeneratorPrintWriterManager;

    return-object p0
.end method

.method public getRangeExpression(I[I)Ljava/lang/String;
    .locals 3

    .line 3407
    invoke-static {p2}, Lantlr/JavaCodeGenerator;->elementsAreRange([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3408
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v1, "getRangeExpression called with non-range"

    invoke-virtual {v0, v1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 3410
    aget v0, p2, v0

    .line 3411
    array-length v1, p2

    add-int/lit8 v1, v1, -0x1

    aget p2, p2, v1

    .line 3412
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, " >= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-direct {p0, v0}, Lantlr/JavaCodeGenerator;->getValueString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " && "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-direct {p0, p1}, Lantlr/JavaCodeGenerator;->lookaheadString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " <= "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-direct {p0, p2}, Lantlr/JavaCodeGenerator;->getValueString(I)Ljava/lang/String;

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

.method protected lookaheadIsEmpty(Lantlr/Alternative;I)Z
    .locals 3

    .line 3457
    iget v0, p1, Lantlr/Alternative;->lookaheadDepth:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 3459
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget v0, p0, Lantlr/Grammar;->maxk:I

    :cond_0
    const/4 p0, 0x1

    move v1, p0

    :goto_0
    if-gt v1, v0, :cond_2

    if-gt v1, p2, :cond_2

    .line 3462
    iget-object v2, p1, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v2, v2, v1

    iget-object v2, v2, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    .line 3463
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

    .line 3506
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    if-nez v0, :cond_0

    return-object p1

    .line 3510
    :cond_0
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v0, v0, Lantlr/TreeWalkerGrammar;

    const-string v1, "_in"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3511
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v0, v0, Lantlr/Grammar;->buildAST:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 3515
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

    .line 3517
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    move v3, v2

    .line 3524
    :cond_2
    :goto_0
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v0

    const-string v4, "_AST"

    if-ge v2, v0, :cond_4

    .line 3525
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    iget-object v0, v0, Lantlr/RuleBlock;->labeledElements:Lantlr/collections/impl/Vector;

    invoke-virtual {v0, v2}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lantlr/AlternativeElement;

    .line 3526
    invoke-virtual {v0}, Lantlr/AlternativeElement;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez v3, :cond_b

    .line 3527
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

    .line 3534
    :cond_4
    iget-object v0, p0, Lantlr/JavaCodeGenerator;->treeVariableMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 3536
    sget-object p2, Lantlr/JavaCodeGenerator;->NONUNIQUE:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v4, " in rule "

    const-string v5, "Ambiguous reference to AST element "

    if-ne v0, p2, :cond_5

    .line 3538
    iget-object p2, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object p0, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lantlr/Tool;->error(Ljava/lang/String;)V

    return-object v2

    .line 3543
    :cond_5
    iget-object p2, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p2}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 3546
    iget-object p2, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget-object p0, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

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

    .line 3551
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

    .line 3557
    :cond_8
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {p0}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 3558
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

    .line 3561
    iput-object p0, p2, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    :cond_a
    return-object p0

    :cond_b
    return-object p1
.end method

.method protected print(Ljava/lang/String;)V
    .locals 1

    .line 109
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    invoke-virtual {p0, p1, v0}, Lantlr/JavaCodeGenerator;->print(Ljava/lang/String;I)V

    return-void
.end method

.method protected print(Ljava/lang/String;I)V
    .locals 2

    const/16 v0, -0x378

    if-gtz p2, :cond_0

    if-ne p2, v0, :cond_1

    .line 113
    :cond_0
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v1

    invoke-interface {v1, p2}, Lantlr/JavaCodeGeneratorPrintWriterManager;->startMapping(I)V

    .line 114
    :cond_1
    invoke-super {p0, p1}, Lantlr/CodeGenerator;->print(Ljava/lang/String;)V

    if-gtz p2, :cond_2

    if-eq p2, v0, :cond_2

    return-void

    .line 116
    :cond_2
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p0

    invoke-interface {p0}, Lantlr/JavaCodeGeneratorPrintWriterManager;->endMapping()V

    return-void
.end method

.method protected printAction(Ljava/lang/String;)V
    .locals 1

    .line 89
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    invoke-virtual {p0, p1, v0}, Lantlr/JavaCodeGenerator;->printAction(Ljava/lang/String;I)V

    return-void
.end method

.method protected printAction(Ljava/lang/String;I)V
    .locals 1

    .line 92
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v0

    invoke-interface {v0, p2}, Lantlr/JavaCodeGeneratorPrintWriterManager;->startMapping(I)V

    .line 93
    invoke-super {p0, p1}, Lantlr/CodeGenerator;->printAction(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p0

    invoke-interface {p0}, Lantlr/JavaCodeGeneratorPrintWriterManager;->endMapping()V

    return-void
.end method

.method public println(Ljava/lang/String;)V
    .locals 1

    .line 98
    iget v0, p0, Lantlr/JavaCodeGenerator;->defaultLine:I

    invoke-virtual {p0, p1, v0}, Lantlr/JavaCodeGenerator;->println(Ljava/lang/String;I)V

    return-void
.end method

.method public println(Ljava/lang/String;I)V
    .locals 2

    const/16 v0, -0x378

    if-gtz p2, :cond_0

    if-ne p2, v0, :cond_1

    .line 102
    :cond_0
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object v1

    invoke-interface {v1, p2}, Lantlr/JavaCodeGeneratorPrintWriterManager;->startSingleSourceLineMapping(I)V

    .line 103
    :cond_1
    invoke-super {p0, p1}, Lantlr/CodeGenerator;->println(Ljava/lang/String;)V

    if-gtz p2, :cond_2

    if-eq p2, v0, :cond_2

    return-void

    .line 105
    :cond_2
    invoke-virtual {p0}, Lantlr/JavaCodeGenerator;->getPrintWriterManager()Lantlr/JavaCodeGeneratorPrintWriterManager;

    move-result-object p0

    invoke-interface {p0}, Lantlr/JavaCodeGeneratorPrintWriterManager;->endMapping()V

    return-void
.end method

.method protected processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;
    .locals 3

    .line 3617
    const-string v0, "Error reading action:"

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_4

    .line 3621
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    if-eqz v1, :cond_2

    .line 3625
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    iget-boolean v1, v1, Lantlr/Grammar;->buildAST:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    const/16 v1, 0x23

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ne v1, v2, :cond_3

    :cond_0
    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/TreeWalkerGrammar;

    if-nez v1, :cond_3

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/LexerGrammar;

    if-nez v1, :cond_1

    iget-object v1, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    instance-of v1, v1, Lantlr/ParserGrammar;

    if-eqz v1, :cond_2

    :cond_1
    const/16 v1, 0x24

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ne v1, v2, :cond_3

    :cond_2
    return-object p1

    .line 3631
    :cond_3
    new-instance v1, Lantlr/actions/java/ActionLexer;

    invoke-direct {v1, p1, p3, p0, p4}, Lantlr/actions/java/ActionLexer;-><init>(Ljava/lang/String;Lantlr/RuleBlock;Lantlr/CodeGenerator;Lantlr/ActionTransInfo;)V

    .line 3637
    invoke-virtual {v1, p2}, Lantlr/actions/java/ActionLexer;->setLineOffset(I)V

    .line 3638
    iget-object p2, p0, Lantlr/JavaCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {p2}, Lantlr/Grammar;->getFilename()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lantlr/actions/java/ActionLexer;->setFilename(Ljava/lang/String;)V

    .line 3639
    iget-object p2, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    invoke-virtual {v1, p2}, Lantlr/actions/java/ActionLexer;->setTool(Lantlr/Tool;)V

    const/4 p2, 0x1

    .line 3642
    :try_start_0
    invoke-virtual {v1, p2}, Lantlr/actions/java/ActionLexer;->mACTION(Z)V

    .line 3643
    invoke-virtual {v1}, Lantlr/actions/java/ActionLexer;->getTokenObject()Lantlr/Token;

    move-result-object p2

    invoke-virtual {p2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lantlr/TokenStreamException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 3656
    :catch_0
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    return-object p1

    .line 3652
    :catch_1
    iget-object p0, p0, Lantlr/JavaCodeGenerator;->antlrTool:Lantlr/Tool;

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

    .line 3648
    invoke-virtual {v1, p0}, Lantlr/actions/java/ActionLexer;->reportError(Lantlr/RecognitionException;)V

    return-object p1

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public setPrintWriterManager(Lantlr/JavaCodeGeneratorPrintWriterManager;)V
    .locals 0

    .line 3738
    iput-object p1, p0, Lantlr/JavaCodeGenerator;->printWriterManager:Lantlr/JavaCodeGeneratorPrintWriterManager;

    return-void
.end method

.method public setTool(Lantlr/Tool;)V
    .locals 0

    .line 3743
    invoke-super {p0, p1}, Lantlr/CodeGenerator;->setTool(Lantlr/Tool;)V

    return-void
.end method
