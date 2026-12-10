package antlr;

import antlr.actions.java.ActionLexer;
import antlr.collections.impl.BitSet;
import antlr.collections.impl.Vector;
import java.io.IOException;
import java.util.Enumeration;
import java.util.Hashtable;
import org.antlr.runtime.BaseRecognizer;

/* loaded from: classes2.dex */
public class JavaCodeGenerator extends CodeGenerator {
    public static final int CONTINUE_LAST_MAPPING = -888;
    protected static final String NONUNIQUE = new String();
    public static final int NO_MAPPING = -999;
    public static final int caseSizeThreshold = 127;
    String commonExtraArgs;
    String commonExtraParams;
    String commonLocalVars;
    String currentASTResult;
    RuleBlock currentRule;
    String exceptionThrown;
    String labeledElementASTType;
    String labeledElementInit;
    String labeledElementType;
    String lt1Value;
    private JavaCodeGeneratorPrintWriterManager printWriterManager;
    private Vector semPreds;
    String throwNoViable;
    private int defaultLine = NO_MAPPING;
    protected int syntacticPredLevel = 0;
    protected boolean genAST = false;
    protected boolean saveText = false;
    Hashtable treeVariableMap = new Hashtable();
    Hashtable declaredASTVariables = new Hashtable();
    int astVarNumber = 1;

    protected void genMatch(BitSet bitSet) {
    }

    public JavaCodeGenerator() {
        this.charFormatter = new JavaCharFormatter();
    }

    @Override // antlr.CodeGenerator
    protected void printAction(String str) {
        printAction(str, this.defaultLine);
    }

    protected void printAction(String str, int i) {
        getPrintWriterManager().startMapping(i);
        super.printAction(str);
        getPrintWriterManager().endMapping();
    }

    @Override // antlr.CodeGenerator
    public void println(String str) {
        println(str, this.defaultLine);
    }

    public void println(String str, int i) {
        if (i > 0 || i == -888) {
            getPrintWriterManager().startSingleSourceLineMapping(i);
        }
        super.println(str);
        if (i > 0 || i == -888) {
            getPrintWriterManager().endMapping();
        }
    }

    @Override // antlr.CodeGenerator
    protected void print(String str) {
        print(str, this.defaultLine);
    }

    protected void print(String str, int i) {
        if (i > 0 || i == -888) {
            getPrintWriterManager().startMapping(i);
        }
        super.print(str);
        if (i > 0 || i == -888) {
            getPrintWriterManager().endMapping();
        }
    }

    @Override // antlr.CodeGenerator
    protected void _print(String str) {
        _print(str, this.defaultLine);
    }

    protected void _print(String str, int i) {
        if (i > 0 || i == -888) {
            getPrintWriterManager().startMapping(i);
        }
        super._print(str);
        if (i > 0 || i == -888) {
            getPrintWriterManager().endMapping();
        }
    }

    @Override // antlr.CodeGenerator
    protected void _println(String str) {
        _println(str, this.defaultLine);
    }

    protected void _println(String str, int i) {
        if (i > 0 || i == -888) {
            getPrintWriterManager().startMapping(i);
        }
        super._println(str);
        if (i > 0 || i == -888) {
            getPrintWriterManager().endMapping();
        }
    }

    protected int addSemPred(String str) {
        this.semPreds.appendElement(str);
        return this.semPreds.size() - 1;
    }

    public void exitIfError() {
        if (this.antlrTool.hasError()) {
            this.antlrTool.fatalError("Exiting due to errors.");
        }
    }

    @Override // antlr.CodeGenerator
    public void gen() {
        try {
            Enumeration elements = this.behavior.grammars.elements();
            while (elements.hasMoreElements()) {
                Grammar grammar = (Grammar) elements.nextElement();
                grammar.setGrammarAnalyzer(this.analyzer);
                grammar.setCodeGenerator(this);
                this.analyzer.setGrammar(grammar);
                setupGrammarParameters(grammar);
                grammar.generate();
                exitIfError();
            }
            Enumeration elements2 = this.behavior.tokenManagers.elements();
            while (elements2.hasMoreElements()) {
                TokenManager tokenManager = (TokenManager) elements2.nextElement();
                if (!tokenManager.isReadOnly()) {
                    genTokenTypes(tokenManager);
                    genTokenInterchange(tokenManager);
                }
                exitIfError();
            }
        } catch (IOException e) {
            this.antlrTool.reportException(e, null);
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(ActionElement actionElement) {
        int i = this.defaultLine;
        try {
            this.defaultLine = actionElement.getLine();
            if (this.DEBUG_CODE_GENERATOR) {
                System.out.println(new StringBuffer("genAction(").append(actionElement).append(")").toString());
            }
            if (actionElement.isSemPred) {
                genSemPred(actionElement.actionText, actionElement.line);
            } else {
                if (this.grammar.hasSyntacticPredicate) {
                    println("if ( inputState.guessing==0 ) {");
                    this.tabs++;
                }
                ActionTransInfo actionTransInfo = new ActionTransInfo();
                String processActionForSpecialSymbols = processActionForSpecialSymbols(actionElement.actionText, actionElement.getLine(), this.currentRule, actionTransInfo);
                if (actionTransInfo.refRuleRoot != null) {
                    println(new StringBuffer().append(actionTransInfo.refRuleRoot).append(" = (").append(this.labeledElementASTType).append(")currentAST.root;").toString());
                }
                printAction(processActionForSpecialSymbols);
                if (actionTransInfo.assignToRoot) {
                    println(new StringBuffer("currentAST.root = ").append(actionTransInfo.refRuleRoot).append(";").toString());
                    println(new StringBuffer("currentAST.child = ").append(actionTransInfo.refRuleRoot).append("!=null &&").append(actionTransInfo.refRuleRoot).append(".getFirstChild()!=null ?").toString(), NO_MAPPING);
                    this.tabs++;
                    println(new StringBuffer().append(actionTransInfo.refRuleRoot).append(".getFirstChild() : ").append(actionTransInfo.refRuleRoot).append(";").toString());
                    this.tabs--;
                    println("currentAST.advanceChildToEnd();");
                }
                if (this.grammar.hasSyntacticPredicate) {
                    this.tabs--;
                    println("}", NO_MAPPING);
                }
            }
        } finally {
            this.defaultLine = i;
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(AlternativeBlock alternativeBlock) {
        if (this.DEBUG_CODE_GENERATOR) {
            System.out.println(new StringBuffer("gen(").append(alternativeBlock).append(")").toString());
        }
        println("{", NO_MAPPING);
        genBlockPreamble(alternativeBlock);
        genBlockInitAction(alternativeBlock);
        String str = this.currentASTResult;
        if (alternativeBlock.getLabel() != null) {
            this.currentASTResult = alternativeBlock.getLabel();
        }
        this.grammar.theLLkAnalyzer.deterministic(alternativeBlock);
        genBlockFinish(genCommonBlock(alternativeBlock, true), this.throwNoViable, alternativeBlock.getLine());
        println("}", NO_MAPPING);
        this.currentASTResult = str;
    }

    @Override // antlr.CodeGenerator
    public void gen(BlockEndElement blockEndElement) {
        if (this.DEBUG_CODE_GENERATOR) {
            System.out.println(new StringBuffer("genRuleEnd(").append(blockEndElement).append(")").toString());
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x0057, code lost:
    
        if (r4.getAutoGenType() != 1) goto L12;
     */
    @Override // antlr.CodeGenerator
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void gen(CharLiteralElement charLiteralElement) {
        if (this.DEBUG_CODE_GENERATOR) {
            System.out.println(new StringBuffer("genChar(").append(charLiteralElement).append(")").toString());
        }
        if (charLiteralElement.getLabel() != null) {
            println(new StringBuffer().append(charLiteralElement.getLabel()).append(" = ").append(this.lt1Value).append(";").toString(), charLiteralElement.getLine());
        }
        boolean z = this.saveText;
        boolean z2 = z;
        this.saveText = z2;
        genMatch(charLiteralElement);
        this.saveText = z;
    }

    @Override // antlr.CodeGenerator
    public void gen(CharRangeElement charRangeElement) {
        int i = this.defaultLine;
        try {
            this.defaultLine = charRangeElement.getLine();
            if (charRangeElement.getLabel() != null && this.syntacticPredLevel == 0) {
                println(new StringBuffer().append(charRangeElement.getLabel()).append(" = ").append(this.lt1Value).append(";").toString());
            }
            boolean z = (this.grammar instanceof LexerGrammar) && (!this.saveText || charRangeElement.getAutoGenType() == 3);
            if (z) {
                println("_saveIndex=text.length();");
            }
            println(new StringBuffer("matchRange(").append(charRangeElement.beginText).append(",").append(charRangeElement.endText).append(");").toString());
            if (z) {
                println("text.setLength(_saveIndex);");
            }
        } finally {
            this.defaultLine = i;
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(LexerGrammar lexerGrammar) throws IOException {
        int i;
        String stripFrontBack;
        String stripFrontBack2;
        int i2 = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            if (lexerGrammar.debuggingOutput) {
                this.semPreds = new Vector();
            }
            setGrammar(lexerGrammar);
            if (!(this.grammar instanceof LexerGrammar)) {
                this.antlrTool.panic("Internal error generating lexer");
            }
            try {
                this.currentOutput = getPrintWriterManager().setupOutput(this.antlrTool, this.grammar);
                this.genAST = false;
                this.saveText = true;
                this.tabs = 0;
                genHeader();
                try {
                    this.defaultLine = this.behavior.getHeaderActionLine("");
                    println(this.behavior.getHeaderAction(""));
                    this.defaultLine = NO_MAPPING;
                    println("import java.io.InputStream;");
                    println("import antlr.TokenStreamException;");
                    println("import antlr.TokenStreamIOException;");
                    println("import antlr.TokenStreamRecognitionException;");
                    println("import antlr.CharStreamException;");
                    println("import antlr.CharStreamIOException;");
                    println("import antlr.ANTLRException;");
                    println("import java.io.Reader;");
                    println("import java.util.Hashtable;");
                    println(new StringBuffer("import antlr.").append(this.grammar.getSuperClass()).append(";").toString());
                    println("import antlr.InputBuffer;");
                    println("import antlr.ByteBuffer;");
                    println("import antlr.CharBuffer;");
                    println("import antlr.Token;");
                    println("import antlr.CommonToken;");
                    println("import antlr.RecognitionException;");
                    println("import antlr.NoViableAltForCharException;");
                    println("import antlr.MismatchedCharException;");
                    println("import antlr.TokenStream;");
                    println("import antlr.ANTLRHashString;");
                    println("import antlr.LexerSharedInputState;");
                    println("import antlr.collections.impl.BitSet;");
                    println("import antlr.SemanticException;");
                    println(this.grammar.preambleAction.getText());
                    String stringBuffer = this.grammar.superClass != null ? this.grammar.superClass : new StringBuffer("antlr.").append(this.grammar.getSuperClass()).toString();
                    if (this.grammar.comment != null) {
                        _println(this.grammar.comment);
                    }
                    String str = "public";
                    Token token = (Token) this.grammar.options.get("classHeaderPrefix");
                    if (token != null && (stripFrontBack2 = StringUtils.stripFrontBack(token.getText(), "\"", "\"")) != null) {
                        str = stripFrontBack2;
                    }
                    print(new StringBuffer().append(str).append(" ").toString());
                    print(new StringBuffer("class ").append(this.grammar.getClassName()).append(" extends ").append(stringBuffer).toString());
                    println(new StringBuffer(" implements ").append(this.grammar.tokenManager.getName()).append(TokenTypesFileSuffix).append(", TokenStream").toString());
                    Token token2 = (Token) this.grammar.options.get("classHeaderSuffix");
                    if (token2 != null && (stripFrontBack = StringUtils.stripFrontBack(token2.getText(), "\"", "\"")) != null) {
                        print(new StringBuffer(", ").append(stripFrontBack).toString());
                    }
                    println(" {");
                    print(processActionForSpecialSymbols(this.grammar.classMemberAction.getText(), this.grammar.classMemberAction.getLine(), this.currentRule, null), this.grammar.classMemberAction.getLine());
                    println(new StringBuffer("public ").append(this.grammar.getClassName()).append("(InputStream in) {").toString());
                    this.tabs++;
                    println("this(new ByteBuffer(in));");
                    this.tabs--;
                    println("}");
                    println(new StringBuffer("public ").append(this.grammar.getClassName()).append("(Reader in) {").toString());
                    this.tabs++;
                    println("this(new CharBuffer(in));");
                    this.tabs--;
                    println("}");
                    println(new StringBuffer("public ").append(this.grammar.getClassName()).append("(InputBuffer ib) {").toString());
                    this.tabs++;
                    if (this.grammar.debuggingOutput) {
                        println("this(new LexerSharedInputState(new antlr.debug.DebuggingInputBuffer(ib)));");
                    } else {
                        println("this(new LexerSharedInputState(ib));");
                    }
                    this.tabs--;
                    println("}");
                    println(new StringBuffer("public ").append(this.grammar.getClassName()).append("(LexerSharedInputState state) {").toString());
                    this.tabs++;
                    println("super(state);");
                    if (this.grammar.debuggingOutput) {
                        println("  ruleNames  = _ruleNames;");
                        println("  semPredNames = _semPredNames;");
                        println("  setupDebugging();");
                    }
                    println(new StringBuffer("caseSensitiveLiterals = ").append(lexerGrammar.caseSensitiveLiterals).append(";").toString());
                    println(new StringBuffer("setCaseSensitive(").append(lexerGrammar.caseSensitive).append(");").toString());
                    println("literals = new Hashtable();");
                    Enumeration tokenSymbolKeys = this.grammar.tokenManager.getTokenSymbolKeys();
                    while (tokenSymbolKeys.hasMoreElements()) {
                        String str2 = (String) tokenSymbolKeys.nextElement();
                        if (str2.charAt(0) == '\"') {
                            TokenSymbol tokenSymbol = this.grammar.tokenManager.getTokenSymbol(str2);
                            if (tokenSymbol instanceof StringLiteralSymbol) {
                                StringLiteralSymbol stringLiteralSymbol = (StringLiteralSymbol) tokenSymbol;
                                println(new StringBuffer().append("literals.put(new ANTLRHashString(").append(stringLiteralSymbol.getId()).append(", this), new Integer(").append(stringLiteralSymbol.getTokenType()).append("));").toString());
                            }
                        }
                    }
                    this.tabs--;
                    println("}");
                    if (this.grammar.debuggingOutput) {
                        println("private static final String _ruleNames[] = {");
                        Enumeration elements = this.grammar.rules.elements();
                        while (elements.hasMoreElements()) {
                            GrammarSymbol grammarSymbol = (GrammarSymbol) elements.nextElement();
                            if (grammarSymbol instanceof RuleSymbol) {
                                println(new StringBuffer().append("  \"").append(((RuleSymbol) grammarSymbol).getId()).append("\",").toString());
                            }
                        }
                        println("};");
                    }
                    genNextToken();
                    Enumeration elements2 = this.grammar.rules.elements();
                    int i3 = 0;
                    while (elements2.hasMoreElements()) {
                        RuleSymbol ruleSymbol = (RuleSymbol) elements2.nextElement();
                        if (!ruleSymbol.getId().equals("mnextToken")) {
                            genRule(ruleSymbol, false, i3);
                            i3++;
                        }
                        exitIfError();
                    }
                    if (this.grammar.debuggingOutput) {
                        genSemPredMap();
                    }
                    genBitsets(this.bitsetsUsed, ((LexerGrammar) this.grammar).charVocabulary.size());
                    println("");
                    println("}");
                    getPrintWriterManager().finishOutput();
                    this.defaultLine = i2;
                } catch (Throwable th) {
                    i = i2;
                    try {
                        this.defaultLine = NO_MAPPING;
                        throw th;
                    } catch (Throwable th2) {
                        th = th2;
                        this.defaultLine = i;
                        throw th;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                i = i2;
            }
        } catch (Throwable th4) {
            th = th4;
            i = i2;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x00fe A[Catch: all -> 0x01a7, TRY_ENTER, TryCatch #0 {all -> 0x01a7, blocks: (B:3:0x0010, B:5:0x001a, B:6:0x0032, B:8:0x0042, B:9:0x0063, B:11:0x007f, B:12:0x0093, B:14:0x00bf, B:15:0x00c5, B:17:0x00d5, B:19:0x00dd, B:21:0x00e9, B:25:0x00fe, B:27:0x0102, B:28:0x0116, B:29:0x014d, B:34:0x00ec, B:36:0x00f0, B:40:0x0084, B:41:0x0054), top: B:2:0x0010 }] */
    @Override // antlr.CodeGenerator
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void gen(OneOrMoreBlock oneOrMoreBlock) {
        boolean z;
        int i = this.defaultLine;
        try {
            this.defaultLine = oneOrMoreBlock.getLine();
            if (this.DEBUG_CODE_GENERATOR) {
                System.out.println(new StringBuffer("gen+(").append(oneOrMoreBlock).append(")").toString());
            }
            println("{", NO_MAPPING);
            genBlockPreamble(oneOrMoreBlock);
            String stringBuffer = oneOrMoreBlock.getLabel() != null ? new StringBuffer("_cnt_").append(oneOrMoreBlock.getLabel()).toString() : new StringBuffer("_cnt").append(oneOrMoreBlock.f203ID).toString();
            println(new StringBuffer("int ").append(stringBuffer).append("=0;").toString());
            String label = oneOrMoreBlock.getLabel() != null ? oneOrMoreBlock.getLabel() : new StringBuffer("_loop").append(oneOrMoreBlock.f203ID).toString();
            println(new StringBuffer().append(label).append(":").toString());
            println("do {");
            this.tabs++;
            genBlockInitAction(oneOrMoreBlock);
            String str = this.currentASTResult;
            if (oneOrMoreBlock.getLabel() != null) {
                this.currentASTResult = oneOrMoreBlock.getLabel();
            }
            this.grammar.theLLkAnalyzer.deterministic(oneOrMoreBlock);
            int i2 = this.grammar.maxk;
            if (!oneOrMoreBlock.greedy && oneOrMoreBlock.exitLookaheadDepth <= this.grammar.maxk && oneOrMoreBlock.exitCache[oneOrMoreBlock.exitLookaheadDepth].containsEpsilon()) {
                i2 = oneOrMoreBlock.exitLookaheadDepth;
            } else if (oneOrMoreBlock.greedy || oneOrMoreBlock.exitLookaheadDepth != Integer.MAX_VALUE) {
                z = false;
                if (z) {
                    if (this.DEBUG_CODE_GENERATOR) {
                        System.out.println(new StringBuffer("nongreedy (...)+ loop; exit depth is ").append(oneOrMoreBlock.exitLookaheadDepth).toString());
                    }
                    String lookaheadTestExpression = getLookaheadTestExpression(oneOrMoreBlock.exitCache, i2);
                    println("// nongreedy exit test", NO_MAPPING);
                    println(new StringBuffer("if ( ").append(stringBuffer).append(">=1 && ").append(lookaheadTestExpression).append(") break ").append(label).append(";").toString(), CONTINUE_LAST_MAPPING);
                }
                genBlockFinish(genCommonBlock(oneOrMoreBlock, false), new StringBuffer("if ( ").append(stringBuffer).append(">=1 ) { break ").append(label).append("; } else {").append(this.throwNoViable).append("}").toString(), oneOrMoreBlock.getLine());
                println(new StringBuffer().append(stringBuffer).append("++;").toString());
                this.tabs--;
                println("} while (true);");
                println("}");
                this.currentASTResult = str;
            }
            z = true;
            if (z) {
            }
            genBlockFinish(genCommonBlock(oneOrMoreBlock, false), new StringBuffer("if ( ").append(stringBuffer).append(">=1 ) { break ").append(label).append("; } else {").append(this.throwNoViable).append("}").toString(), oneOrMoreBlock.getLine());
            println(new StringBuffer().append(stringBuffer).append("++;").toString());
            this.tabs--;
            println("} while (true);");
            println("}");
            this.currentASTResult = str;
        } finally {
            this.defaultLine = i;
        }
    }

    /* JADX WARN: Finally extract failed */
    @Override // antlr.CodeGenerator
    public void gen(ParserGrammar parserGrammar) throws IOException {
        String stripFrontBack;
        String stripFrontBack2;
        int i = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            if (parserGrammar.debuggingOutput) {
                this.semPreds = new Vector();
            }
            setGrammar(parserGrammar);
            if (!(this.grammar instanceof ParserGrammar)) {
                this.antlrTool.panic("Internal error generating parser");
            }
            this.currentOutput = getPrintWriterManager().setupOutput(this.antlrTool, this.grammar);
            this.genAST = this.grammar.buildAST;
            this.tabs = 0;
            genHeader();
            try {
                this.defaultLine = this.behavior.getHeaderActionLine("");
                println(this.behavior.getHeaderAction(""));
                this.defaultLine = NO_MAPPING;
                println("import antlr.TokenBuffer;");
                println("import antlr.TokenStreamException;");
                println("import antlr.TokenStreamIOException;");
                println("import antlr.ANTLRException;");
                println(new StringBuffer("import antlr.").append(this.grammar.getSuperClass()).append(";").toString());
                println("import antlr.Token;");
                println("import antlr.TokenStream;");
                println("import antlr.RecognitionException;");
                println("import antlr.NoViableAltException;");
                println("import antlr.MismatchedTokenException;");
                println("import antlr.SemanticException;");
                println("import antlr.ParserSharedInputState;");
                println("import antlr.collections.impl.BitSet;");
                if (this.genAST) {
                    println("import antlr.collections.AST;");
                    println("import java.util.Hashtable;");
                    println("import antlr.ASTFactory;");
                    println("import antlr.ASTPair;");
                    println("import antlr.collections.impl.ASTArray;");
                }
                println(this.grammar.preambleAction.getText());
                String stringBuffer = this.grammar.superClass != null ? this.grammar.superClass : new StringBuffer("antlr.").append(this.grammar.getSuperClass()).toString();
                if (this.grammar.comment != null) {
                    _println(this.grammar.comment);
                }
                String str = "public";
                Token token = (Token) this.grammar.options.get("classHeaderPrefix");
                if (token != null && (stripFrontBack2 = StringUtils.stripFrontBack(token.getText(), "\"", "\"")) != null) {
                    str = stripFrontBack2;
                }
                print(new StringBuffer().append(str).append(" ").toString());
                print(new StringBuffer("class ").append(this.grammar.getClassName()).append(" extends ").append(stringBuffer).toString());
                println(new StringBuffer("       implements ").append(this.grammar.tokenManager.getName()).append(TokenTypesFileSuffix).toString());
                Token token2 = (Token) this.grammar.options.get("classHeaderSuffix");
                if (token2 != null && (stripFrontBack = StringUtils.stripFrontBack(token2.getText(), "\"", "\"")) != null) {
                    print(new StringBuffer(", ").append(stripFrontBack).toString());
                }
                println(" {");
                if (this.grammar.debuggingOutput) {
                    println("private static final String _ruleNames[] = {");
                    Enumeration elements = this.grammar.rules.elements();
                    while (elements.hasMoreElements()) {
                        GrammarSymbol grammarSymbol = (GrammarSymbol) elements.nextElement();
                        if (grammarSymbol instanceof RuleSymbol) {
                            println(new StringBuffer().append("  \"").append(((RuleSymbol) grammarSymbol).getId()).append("\",").toString());
                        }
                    }
                    println("};");
                }
                print(processActionForSpecialSymbols(this.grammar.classMemberAction.getText(), this.grammar.classMemberAction.getLine(), this.currentRule, null), this.grammar.classMemberAction.getLine());
                println("");
                println(new StringBuffer().append("protected ").append(this.grammar.getClassName()).append("(TokenBuffer tokenBuf, int k) {").toString());
                println("  super(tokenBuf,k);");
                println("  tokenNames = _tokenNames;");
                if (this.grammar.debuggingOutput) {
                    println("  ruleNames  = _ruleNames;");
                    println("  semPredNames = _semPredNames;");
                    println("  setupDebugging(tokenBuf);");
                }
                if (this.grammar.buildAST) {
                    println("  buildTokenTypeASTClassMap();");
                    println("  astFactory = new ASTFactory(getTokenTypeToASTClassMap());");
                }
                println("}");
                println("");
                println(new StringBuffer().append("public ").append(this.grammar.getClassName()).append("(TokenBuffer tokenBuf) {").toString());
                println(new StringBuffer().append("  this(tokenBuf,").append(this.grammar.maxk).append(");").toString());
                println("}");
                println("");
                println(new StringBuffer().append("protected ").append(this.grammar.getClassName()).append("(TokenStream lexer, int k) {").toString());
                println("  super(lexer,k);");
                println("  tokenNames = _tokenNames;");
                if (this.grammar.debuggingOutput) {
                    println("  ruleNames  = _ruleNames;");
                    println("  semPredNames = _semPredNames;");
                    println("  setupDebugging(lexer);");
                }
                if (this.grammar.buildAST) {
                    println("  buildTokenTypeASTClassMap();");
                    println("  astFactory = new ASTFactory(getTokenTypeToASTClassMap());");
                }
                println("}");
                println("");
                println(new StringBuffer().append("public ").append(this.grammar.getClassName()).append("(TokenStream lexer) {").toString());
                println(new StringBuffer().append("  this(lexer,").append(this.grammar.maxk).append(");").toString());
                println("}");
                println("");
                println(new StringBuffer().append("public ").append(this.grammar.getClassName()).append("(ParserSharedInputState state) {").toString());
                println(new StringBuffer().append("  super(state,").append(this.grammar.maxk).append(");").toString());
                println("  tokenNames = _tokenNames;");
                if (this.grammar.buildAST) {
                    println("  buildTokenTypeASTClassMap();");
                    println("  astFactory = new ASTFactory(getTokenTypeToASTClassMap());");
                }
                println("}");
                println("");
                Enumeration elements2 = this.grammar.rules.elements();
                int i2 = 0;
                while (elements2.hasMoreElements()) {
                    GrammarSymbol grammarSymbol2 = (GrammarSymbol) elements2.nextElement();
                    if (grammarSymbol2 instanceof RuleSymbol) {
                        RuleSymbol ruleSymbol = (RuleSymbol) grammarSymbol2;
                        genRule(ruleSymbol, ruleSymbol.references.size() == 0, i2);
                        i2++;
                    }
                    exitIfError();
                }
                genTokenStrings();
                if (this.grammar.buildAST) {
                    genTokenASTNodeMap();
                }
                genBitsets(this.bitsetsUsed, this.grammar.tokenManager.maxTokenType());
                if (this.grammar.debuggingOutput) {
                    genSemPredMap();
                }
                println("");
                println("}");
                getPrintWriterManager().finishOutput();
            } catch (Throwable th) {
                this.defaultLine = NO_MAPPING;
                throw th;
            }
        } finally {
            this.defaultLine = i;
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(RuleRefElement ruleRefElement) {
        int i = this.defaultLine;
        try {
            this.defaultLine = ruleRefElement.getLine();
            if (this.DEBUG_CODE_GENERATOR) {
                System.out.println(new StringBuffer("genRR(").append(ruleRefElement).append(")").toString());
            }
            RuleSymbol ruleSymbol = (RuleSymbol) this.grammar.getSymbol(ruleRefElement.targetRule);
            if (ruleSymbol == null || !ruleSymbol.isDefined()) {
                this.antlrTool.error(new StringBuffer("Rule '").append(ruleRefElement.targetRule).append("' is not defined").toString(), this.grammar.getFilename(), ruleRefElement.getLine(), ruleRefElement.getColumn());
            } else if (!(ruleSymbol instanceof RuleSymbol)) {
                this.antlrTool.error(new StringBuffer("'").append(ruleRefElement.targetRule).append("' does not name a grammar rule").toString(), this.grammar.getFilename(), ruleRefElement.getLine(), ruleRefElement.getColumn());
            } else {
                genErrorTryForElement(ruleRefElement);
                if ((this.grammar instanceof TreeWalkerGrammar) && ruleRefElement.getLabel() != null && this.syntacticPredLevel == 0) {
                    println(new StringBuffer().append(ruleRefElement.getLabel()).append(" = _t==ASTNULL ? null : ").append(this.lt1Value).append(";").toString());
                }
                if ((this.grammar instanceof LexerGrammar) && (!this.saveText || ruleRefElement.getAutoGenType() == 3)) {
                    println("_saveIndex=text.length();");
                }
                printTabs();
                if (ruleRefElement.idAssign != null) {
                    if (ruleSymbol.block.returnAction == null) {
                        this.antlrTool.warning(new StringBuffer("Rule '").append(ruleRefElement.targetRule).append("' has no return type").toString(), this.grammar.getFilename(), ruleRefElement.getLine(), ruleRefElement.getColumn());
                    }
                    _print(new StringBuffer().append(ruleRefElement.idAssign).append("=").toString());
                } else if (!(this.grammar instanceof LexerGrammar) && this.syntacticPredLevel == 0 && ruleSymbol.block.returnAction != null) {
                    this.antlrTool.warning(new StringBuffer("Rule '").append(ruleRefElement.targetRule).append("' returns a value").toString(), this.grammar.getFilename(), ruleRefElement.getLine(), ruleRefElement.getColumn());
                }
                GenRuleInvocation(ruleRefElement);
                if ((this.grammar instanceof LexerGrammar) && (!this.saveText || ruleRefElement.getAutoGenType() == 3)) {
                    println("text.setLength(_saveIndex);");
                }
                if (this.syntacticPredLevel == 0) {
                    if (this.grammar.hasSyntacticPredicate && ((!this.grammar.buildAST || ruleRefElement.getLabel() == null) && this.genAST)) {
                        ruleRefElement.getAutoGenType();
                    }
                    if (this.grammar.buildAST && ruleRefElement.getLabel() != null) {
                        println(new StringBuffer().append(ruleRefElement.getLabel()).append("_AST = (").append(this.labeledElementASTType).append(")returnAST;").toString());
                    }
                    if (this.genAST) {
                        int autoGenType = ruleRefElement.getAutoGenType();
                        if (autoGenType == 1) {
                            println("astFactory.addASTChild(currentAST, returnAST);");
                        } else if (autoGenType == 2) {
                            this.antlrTool.error("Internal: encountered ^ after rule reference");
                        }
                    }
                    if ((this.grammar instanceof LexerGrammar) && ruleRefElement.getLabel() != null) {
                        println(new StringBuffer().append(ruleRefElement.getLabel()).append("=_returnToken;").toString());
                    }
                }
                genErrorCatchForElement(ruleRefElement);
            }
        } finally {
            this.defaultLine = i;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:12:0x005e, code lost:
    
        if (r4.getAutoGenType() != 1) goto L14;
     */
    @Override // antlr.CodeGenerator
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void gen(StringLiteralElement stringLiteralElement) {
        if (this.DEBUG_CODE_GENERATOR) {
            System.out.println(new StringBuffer("genString(").append(stringLiteralElement).append(")").toString());
        }
        if (stringLiteralElement.getLabel() != null && this.syntacticPredLevel == 0) {
            println(new StringBuffer().append(stringLiteralElement.getLabel()).append(" = ").append(this.lt1Value).append(";").toString(), stringLiteralElement.getLine());
        }
        genElementAST(stringLiteralElement);
        boolean z = this.saveText;
        boolean z2 = z;
        this.saveText = z2;
        genMatch(stringLiteralElement);
        this.saveText = z;
        if (this.grammar instanceof TreeWalkerGrammar) {
            println("_t = _t.getNextSibling();", stringLiteralElement.getLine());
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(TokenRangeElement tokenRangeElement) {
        genErrorTryForElement(tokenRangeElement);
        if (tokenRangeElement.getLabel() != null && this.syntacticPredLevel == 0) {
            println(new StringBuffer().append(tokenRangeElement.getLabel()).append(" = ").append(this.lt1Value).append(";").toString(), tokenRangeElement.getLine());
        }
        genElementAST(tokenRangeElement);
        println(new StringBuffer("matchRange(").append(tokenRangeElement.beginText).append(",").append(tokenRangeElement.endText).append(");").toString(), tokenRangeElement.getLine());
        genErrorCatchForElement(tokenRangeElement);
    }

    @Override // antlr.CodeGenerator
    public void gen(TokenRefElement tokenRefElement) {
        if (this.DEBUG_CODE_GENERATOR) {
            System.out.println(new StringBuffer("genTokenRef(").append(tokenRefElement).append(")").toString());
        }
        if (this.grammar instanceof LexerGrammar) {
            this.antlrTool.panic("Token reference found in lexer");
        }
        genErrorTryForElement(tokenRefElement);
        if (tokenRefElement.getLabel() != null && this.syntacticPredLevel == 0) {
            println(new StringBuffer().append(tokenRefElement.getLabel()).append(" = ").append(this.lt1Value).append(";").toString(), tokenRefElement.getLine());
        }
        genElementAST(tokenRefElement);
        genMatch(tokenRefElement);
        genErrorCatchForElement(tokenRefElement);
        if (this.grammar instanceof TreeWalkerGrammar) {
            println("_t = _t.getNextSibling();", tokenRefElement.getLine());
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(TreeElement treeElement) {
        int i = this.defaultLine;
        try {
            this.defaultLine = treeElement.getLine();
            println(new StringBuffer("AST __t").append(treeElement.f203ID).append(" = _t;").toString());
            if (treeElement.root.getLabel() != null) {
                println(new StringBuffer().append(treeElement.root.getLabel()).append(" = _t==ASTNULL ? null :(").append(this.labeledElementASTType).append(")_t;").toString(), treeElement.root.getLine());
            }
            if (treeElement.root.getAutoGenType() == 3) {
                this.antlrTool.error("Suffixing a root node with '!' is not implemented", this.grammar.getFilename(), treeElement.getLine(), treeElement.getColumn());
                treeElement.root.setAutoGenType(1);
            }
            if (treeElement.root.getAutoGenType() == 2) {
                this.antlrTool.warning("Suffixing a root node with '^' is redundant; already a root", this.grammar.getFilename(), treeElement.getLine(), treeElement.getColumn());
                treeElement.root.setAutoGenType(1);
            }
            genElementAST(treeElement.root);
            if (this.grammar.buildAST) {
                println(new StringBuffer("ASTPair __currentAST").append(treeElement.f203ID).append(" = currentAST.copy();").toString());
                println("currentAST.root = currentAST.child;");
                println("currentAST.child = null;");
            }
            if (treeElement.root instanceof WildcardElement) {
                println("if ( _t==null ) throw new MismatchedTokenException();", treeElement.root.getLine());
            } else {
                genMatch(treeElement.root);
            }
            println("_t = _t.getFirstChild();");
            for (int i2 = 0; i2 < treeElement.getAlternatives().size(); i2++) {
                for (AlternativeElement alternativeElement = treeElement.getAlternativeAt(i2).head; alternativeElement != null; alternativeElement = alternativeElement.next) {
                    alternativeElement.generate();
                }
            }
            if (this.grammar.buildAST) {
                println(new StringBuffer().append("currentAST = __currentAST").append(treeElement.f203ID).append(";").toString());
            }
            println(new StringBuffer().append("_t = __t").append(treeElement.f203ID).append(";").toString());
            println("_t = _t.getNextSibling();");
        } finally {
            this.defaultLine = i;
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(TreeWalkerGrammar treeWalkerGrammar) throws IOException {
        String stripFrontBack;
        String stripFrontBack2;
        int i = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            setGrammar(treeWalkerGrammar);
            if (!(this.grammar instanceof TreeWalkerGrammar)) {
                this.antlrTool.panic("Internal error generating tree-walker");
            }
            this.currentOutput = getPrintWriterManager().setupOutput(this.antlrTool, this.grammar);
            this.genAST = this.grammar.buildAST;
            this.tabs = 0;
            genHeader();
            try {
                this.defaultLine = this.behavior.getHeaderActionLine("");
                println(this.behavior.getHeaderAction(""));
                this.defaultLine = NO_MAPPING;
                println(new StringBuffer("import antlr.").append(this.grammar.getSuperClass()).append(";").toString());
                println("import antlr.Token;");
                println("import antlr.collections.AST;");
                println("import antlr.RecognitionException;");
                println("import antlr.ANTLRException;");
                println("import antlr.NoViableAltException;");
                println("import antlr.MismatchedTokenException;");
                println("import antlr.SemanticException;");
                println("import antlr.collections.impl.BitSet;");
                println("import antlr.ASTPair;");
                println("import antlr.collections.impl.ASTArray;");
                println(this.grammar.preambleAction.getText());
                String stringBuffer = this.grammar.superClass != null ? this.grammar.superClass : new StringBuffer("antlr.").append(this.grammar.getSuperClass()).toString();
                println("");
                if (this.grammar.comment != null) {
                    _println(this.grammar.comment);
                }
                String str = "public";
                Token token = (Token) this.grammar.options.get("classHeaderPrefix");
                if (token != null && (stripFrontBack2 = StringUtils.stripFrontBack(token.getText(), "\"", "\"")) != null) {
                    str = stripFrontBack2;
                }
                print(new StringBuffer().append(str).append(" ").toString());
                print(new StringBuffer("class ").append(this.grammar.getClassName()).append(" extends ").append(stringBuffer).toString());
                println(new StringBuffer("       implements ").append(this.grammar.tokenManager.getName()).append(TokenTypesFileSuffix).toString());
                Token token2 = (Token) this.grammar.options.get("classHeaderSuffix");
                if (token2 != null && (stripFrontBack = StringUtils.stripFrontBack(token2.getText(), "\"", "\"")) != null) {
                    print(new StringBuffer(", ").append(stripFrontBack).toString());
                }
                println(" {");
                print(processActionForSpecialSymbols(this.grammar.classMemberAction.getText(), this.grammar.classMemberAction.getLine(), this.currentRule, null), this.grammar.classMemberAction.getLine());
                println(new StringBuffer("public ").append(this.grammar.getClassName()).append("() {").toString());
                this.tabs++;
                println("tokenNames = _tokenNames;");
                this.tabs--;
                println("}");
                println("");
                Enumeration elements = this.grammar.rules.elements();
                int i2 = 0;
                while (elements.hasMoreElements()) {
                    GrammarSymbol grammarSymbol = (GrammarSymbol) elements.nextElement();
                    if (grammarSymbol instanceof RuleSymbol) {
                        RuleSymbol ruleSymbol = (RuleSymbol) grammarSymbol;
                        genRule(ruleSymbol, ruleSymbol.references.size() == 0, i2);
                        i2++;
                    }
                    exitIfError();
                }
                genTokenStrings();
                genBitsets(this.bitsetsUsed, this.grammar.tokenManager.maxTokenType());
                println("}");
                println("");
                getPrintWriterManager().finishOutput();
            } catch (Throwable th) {
                this.defaultLine = NO_MAPPING;
                throw th;
            }
        } finally {
            this.defaultLine = i;
        }
    }

    @Override // antlr.CodeGenerator
    public void gen(WildcardElement wildcardElement) {
        int i = this.defaultLine;
        try {
            this.defaultLine = wildcardElement.getLine();
            if (wildcardElement.getLabel() != null && this.syntacticPredLevel == 0) {
                println(new StringBuffer().append(wildcardElement.getLabel()).append(" = ").append(this.lt1Value).append(";").toString());
            }
            genElementAST(wildcardElement);
            if (this.grammar instanceof TreeWalkerGrammar) {
                println("if ( _t==null ) throw new MismatchedTokenException();");
            } else if (this.grammar instanceof LexerGrammar) {
                if ((this.grammar instanceof LexerGrammar) && (!this.saveText || wildcardElement.getAutoGenType() == 3)) {
                    println("_saveIndex=text.length();");
                }
                println("matchNot(EOF_CHAR);");
                if ((this.grammar instanceof LexerGrammar) && (!this.saveText || wildcardElement.getAutoGenType() == 3)) {
                    println("text.setLength(_saveIndex);");
                }
            } else {
                println(new StringBuffer("matchNot(").append(getValueString(1)).append(");").toString());
            }
            if (this.grammar instanceof TreeWalkerGrammar) {
                println("_t = _t.getNextSibling();");
            }
        } finally {
            this.defaultLine = i;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x00bb A[Catch: all -> 0x012c, TRY_ENTER, TryCatch #0 {all -> 0x012c, blocks: (B:3:0x000c, B:5:0x0016, B:6:0x002e, B:8:0x003c, B:9:0x0050, B:11:0x007c, B:12:0x0082, B:14:0x0092, B:16:0x009a, B:18:0x00a6, B:22:0x00bb, B:24:0x00bf, B:25:0x00d3, B:26:0x00fc, B:31:0x00a9, B:33:0x00ad, B:37:0x0041), top: B:2:0x000c }] */
    @Override // antlr.CodeGenerator
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void gen(ZeroOrMoreBlock zeroOrMoreBlock) {
        String stringBuffer;
        boolean z;
        int i = this.defaultLine;
        try {
            this.defaultLine = zeroOrMoreBlock.getLine();
            if (this.DEBUG_CODE_GENERATOR) {
                System.out.println(new StringBuffer("gen*(").append(zeroOrMoreBlock).append(")").toString());
            }
            println("{");
            genBlockPreamble(zeroOrMoreBlock);
            if (zeroOrMoreBlock.getLabel() != null) {
                stringBuffer = zeroOrMoreBlock.getLabel();
            } else {
                stringBuffer = new StringBuffer("_loop").append(zeroOrMoreBlock.f203ID).toString();
            }
            println(new StringBuffer().append(stringBuffer).append(":").toString());
            println("do {");
            this.tabs++;
            genBlockInitAction(zeroOrMoreBlock);
            String str = this.currentASTResult;
            if (zeroOrMoreBlock.getLabel() != null) {
                this.currentASTResult = zeroOrMoreBlock.getLabel();
            }
            this.grammar.theLLkAnalyzer.deterministic(zeroOrMoreBlock);
            int i2 = this.grammar.maxk;
            if (!zeroOrMoreBlock.greedy && zeroOrMoreBlock.exitLookaheadDepth <= this.grammar.maxk && zeroOrMoreBlock.exitCache[zeroOrMoreBlock.exitLookaheadDepth].containsEpsilon()) {
                i2 = zeroOrMoreBlock.exitLookaheadDepth;
            } else if (zeroOrMoreBlock.greedy || zeroOrMoreBlock.exitLookaheadDepth != Integer.MAX_VALUE) {
                z = false;
                if (z) {
                    if (this.DEBUG_CODE_GENERATOR) {
                        System.out.println(new StringBuffer("nongreedy (...)* loop; exit depth is ").append(zeroOrMoreBlock.exitLookaheadDepth).toString());
                    }
                    String lookaheadTestExpression = getLookaheadTestExpression(zeroOrMoreBlock.exitCache, i2);
                    println("// nongreedy exit test");
                    println(new StringBuffer("if (").append(lookaheadTestExpression).append(") break ").append(stringBuffer).append(";").toString());
                }
                genBlockFinish(genCommonBlock(zeroOrMoreBlock, false), new StringBuffer("break ").append(stringBuffer).append(";").toString(), zeroOrMoreBlock.getLine());
                this.tabs--;
                println("} while (true);");
                println("}");
                this.currentASTResult = str;
            }
            z = true;
            if (z) {
            }
            genBlockFinish(genCommonBlock(zeroOrMoreBlock, false), new StringBuffer("break ").append(stringBuffer).append(";").toString(), zeroOrMoreBlock.getLine());
            this.tabs--;
            println("} while (true);");
            println("}");
            this.currentASTResult = str;
        } finally {
            this.defaultLine = i;
        }
    }

    protected void genAlt(Alternative alternative, AlternativeBlock alternativeBlock) {
        boolean z = this.genAST;
        boolean z2 = false;
        this.genAST = z && alternative.getAutoGen();
        boolean z3 = this.saveText;
        if (z3 && alternative.getAutoGen()) {
            z2 = true;
        }
        this.saveText = z2;
        Hashtable hashtable = this.treeVariableMap;
        this.treeVariableMap = new Hashtable();
        if (alternative.exceptionSpec != null) {
            println("try {      // for error handling", alternative.head.getLine());
            this.tabs++;
        }
        for (AlternativeElement alternativeElement = alternative.head; !(alternativeElement instanceof BlockEndElement); alternativeElement = alternativeElement.next) {
            alternativeElement.generate();
        }
        if (this.genAST) {
            if (alternativeBlock instanceof RuleBlock) {
                boolean z4 = this.grammar.hasSyntacticPredicate;
                println(new StringBuffer().append(((RuleBlock) alternativeBlock).getRuleName()).append("_AST = (").append(this.labeledElementASTType).append(")currentAST.root;").toString(), CONTINUE_LAST_MAPPING);
                boolean z5 = this.grammar.hasSyntacticPredicate;
            } else if (alternativeBlock.getLabel() != null) {
                this.antlrTool.warning("Labeled subrules not yet supported", this.grammar.getFilename(), alternativeBlock.getLine(), alternativeBlock.getColumn());
            }
        }
        if (alternative.exceptionSpec != null) {
            this.tabs--;
            println("}", NO_MAPPING);
            genErrorHandler(alternative.exceptionSpec);
        }
        this.genAST = z;
        this.saveText = z3;
        this.treeVariableMap = hashtable;
    }

    protected void genBitsets(Vector vector, int i) {
        println("", NO_MAPPING);
        for (int i2 = 0; i2 < vector.size(); i2++) {
            BitSet bitSet = (BitSet) vector.elementAt(i2);
            bitSet.growToInclude(i);
            genBitSet(bitSet, i2);
        }
    }

    private void genBitSet(BitSet bitSet, int i) {
        int i2 = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            println(new StringBuffer("private static final long[] mk").append(getBitsetName(i)).append("() {").toString());
            int lengthInLongWords = bitSet.lengthInLongWords();
            if (lengthInLongWords < 8) {
                println(new StringBuffer("\tlong[] data = { ").append(bitSet.toStringOfWords()).append("};").toString());
            } else {
                println(new StringBuffer("\tlong[] data = new long[").append(lengthInLongWords).append("];").toString());
                long[] packedArray = bitSet.toPackedArray();
                int i3 = 0;
                while (i3 < packedArray.length) {
                    long j = packedArray[i3];
                    if (j == 0) {
                        i3++;
                    } else {
                        int i4 = i3 + 1;
                        if (i4 == packedArray.length || j != packedArray[i4]) {
                            println(new StringBuffer().append("\tdata[").append(i3).append("]=").append(packedArray[i3]).append("L;").toString());
                        } else {
                            while (i4 < packedArray.length && packedArray[i4] == packedArray[i3]) {
                                i4++;
                            }
                            println(new StringBuffer().append("\tfor (int i = ").append(i3).append("; i<=").append(i4 - 1).append("; i++) { data[i]=").append(packedArray[i3]).append("L; }").toString());
                        }
                        i3 = i4;
                    }
                }
            }
            println("\treturn data;");
            println("}");
            println(new StringBuffer().append("public static final BitSet ").append(getBitsetName(i)).append(" = new BitSet(").append("mk").append(getBitsetName(i)).append("()").append(");").toString());
        } finally {
            this.defaultLine = i2;
        }
    }

    private void genBlockFinish(JavaBlockFinishingInfo javaBlockFinishingInfo, String str, int i) {
        int i2 = this.defaultLine;
        try {
            this.defaultLine = i;
            if (javaBlockFinishingInfo.needAnErrorClause && (javaBlockFinishingInfo.generatedAnIf || javaBlockFinishingInfo.generatedSwitch)) {
                if (javaBlockFinishingInfo.generatedAnIf) {
                    println("else {");
                } else {
                    println("{");
                }
                this.tabs++;
                println(str);
                this.tabs--;
                println("}");
            }
            if (javaBlockFinishingInfo.postscript != null) {
                println(javaBlockFinishingInfo.postscript);
            }
        } finally {
            this.defaultLine = i2;
        }
    }

    protected void genBlockInitAction(AlternativeBlock alternativeBlock) {
        if (alternativeBlock.initAction != null) {
            printAction(processActionForSpecialSymbols(alternativeBlock.initAction, alternativeBlock.getLine(), this.currentRule, null), alternativeBlock.getLine());
        }
    }

    protected void genBlockPreamble(AlternativeBlock alternativeBlock) {
        if (alternativeBlock instanceof RuleBlock) {
            RuleBlock ruleBlock = (RuleBlock) alternativeBlock;
            if (ruleBlock.labeledElements != null) {
                for (int i = 0; i < ruleBlock.labeledElements.size(); i++) {
                    AlternativeElement alternativeElement = (AlternativeElement) ruleBlock.labeledElements.elementAt(i);
                    int i2 = this.defaultLine;
                    try {
                        this.defaultLine = alternativeElement.getLine();
                        if ((alternativeElement instanceof RuleRefElement) || ((alternativeElement instanceof AlternativeBlock) && !(alternativeElement instanceof RuleBlock) && !(alternativeElement instanceof SynPredBlock))) {
                            if (!(alternativeElement instanceof RuleRefElement) && ((AlternativeBlock) alternativeElement).not && this.analyzer.subruleCanBeInverted((AlternativeBlock) alternativeElement, this.grammar instanceof LexerGrammar)) {
                                println(new StringBuffer().append(this.labeledElementType).append(" ").append(alternativeElement.getLabel()).append(" = ").append(this.labeledElementInit).append(";").toString());
                                if (this.grammar.buildAST) {
                                    genASTDeclaration(alternativeElement);
                                }
                            } else {
                                if (this.grammar.buildAST) {
                                    genASTDeclaration(alternativeElement);
                                }
                                if (this.grammar instanceof LexerGrammar) {
                                    println(new StringBuffer().append("Token ").append(alternativeElement.getLabel()).append("=null;").toString());
                                }
                                if (this.grammar instanceof TreeWalkerGrammar) {
                                    println(new StringBuffer().append(this.labeledElementType).append(" ").append(alternativeElement.getLabel()).append(" = ").append(this.labeledElementInit).append(";").toString());
                                }
                            }
                        } else {
                            println(new StringBuffer().append(this.labeledElementType).append(" ").append(alternativeElement.getLabel()).append(" = ").append(this.labeledElementInit).append(";").toString());
                            if (this.grammar.buildAST) {
                                if ((alternativeElement instanceof GrammarAtom) && ((GrammarAtom) alternativeElement).getASTNodeType() != null) {
                                    genASTDeclaration(alternativeElement, ((GrammarAtom) alternativeElement).getASTNodeType());
                                } else {
                                    genASTDeclaration(alternativeElement);
                                }
                            }
                        }
                        this.defaultLine = i2;
                    } catch (Throwable th) {
                        this.defaultLine = i2;
                        throw th;
                    }
                }
            }
        }
    }

    protected void genCases(BitSet bitSet, int i) {
        int i2 = this.defaultLine;
        try {
            this.defaultLine = i;
            if (this.DEBUG_CODE_GENERATOR) {
                System.out.println(new StringBuffer("genCases(").append(bitSet).append(")").toString());
            }
            int[] array = bitSet.toArray();
            int i3 = this.grammar instanceof LexerGrammar ? 4 : 1;
            boolean z = true;
            int i4 = 1;
            for (int i5 : array) {
                if (i4 == 1) {
                    print("");
                } else {
                    _print("  ");
                }
                _print(new StringBuffer().append("case ").append(getValueString(i5)).append(":").toString());
                if (i4 == i3) {
                    _println("");
                    z = true;
                    i4 = 1;
                } else {
                    i4++;
                    z = false;
                }
            }
            if (!z) {
                _println("");
            }
        } finally {
            this.defaultLine = i2;
        }
    }

    public JavaBlockFinishingInfo genCommonBlock(AlternativeBlock alternativeBlock, boolean z) {
        int i;
        String str;
        int i2;
        int i3;
        JavaBlockFinishingInfo javaBlockFinishingInfo;
        int i4;
        int i5;
        int i6;
        int i7;
        boolean lookaheadIsEmpty;
        String lookaheadTestExpression;
        int i8;
        int i9;
        String str2;
        boolean z2;
        JavaBlockFinishingInfo javaBlockFinishingInfo2;
        String str3;
        int i10;
        int i11 = this.defaultLine;
        try {
            this.defaultLine = alternativeBlock.getLine();
            JavaBlockFinishingInfo javaBlockFinishingInfo3 = new JavaBlockFinishingInfo();
            if (this.DEBUG_CODE_GENERATOR) {
                System.out.println(new StringBuffer("genCommonBlock(").append(alternativeBlock).append(")").toString());
            }
            boolean z3 = this.genAST;
            int i12 = 1;
            this.genAST = z3 && alternativeBlock.getAutoGen();
            boolean z4 = this.saveText;
            this.saveText = z4 && alternativeBlock.getAutoGen();
            str = "";
            if (alternativeBlock.not && this.analyzer.subruleCanBeInverted(alternativeBlock, this.grammar instanceof LexerGrammar)) {
                if (this.DEBUG_CODE_GENERATOR) {
                    System.out.println("special case: ~(subrule)");
                }
                Lookahead look = this.analyzer.look(1, alternativeBlock);
                if (alternativeBlock.getLabel() != null && this.syntacticPredLevel == 0) {
                    println(new StringBuffer().append(alternativeBlock.getLabel()).append(" = ").append(this.lt1Value).append(";").toString());
                }
                genElementAST(alternativeBlock);
                println(new StringBuffer("match(").append(this.grammar instanceof TreeWalkerGrammar ? "_t," : "").append(getBitsetName(markBitsetForGen(look.fset))).append(");").toString());
                if (this.grammar instanceof TreeWalkerGrammar) {
                    println("_t = _t.getNextSibling();");
                }
            } else {
                if (alternativeBlock.getAlternatives().size() == 1) {
                    Alternative alternativeAt = alternativeBlock.getAlternativeAt(0);
                    if (alternativeAt.synPred != null) {
                        this.antlrTool.warning("Syntactic predicate superfluous for single alternative", this.grammar.getFilename(), alternativeBlock.getAlternativeAt(0).synPred.getLine(), alternativeBlock.getAlternativeAt(0).synPred.getColumn());
                    }
                    if (z) {
                        if (alternativeAt.semPred != null) {
                            genSemPred(alternativeAt.semPred, alternativeBlock.line);
                        }
                        genAlt(alternativeAt, alternativeBlock);
                    }
                }
                int i13 = 0;
                for (int i14 = 0; i14 < alternativeBlock.getAlternatives().size(); i14++) {
                    if (suitableForCaseExpression(alternativeBlock.getAlternativeAt(i14))) {
                        i13++;
                    }
                }
                String str4 = "{";
                if (i13 >= this.makeSwitchThreshold) {
                    String lookaheadString = lookaheadString(1);
                    if (this.grammar instanceof TreeWalkerGrammar) {
                        println("if (_t==null) _t=ASTNULL;");
                    }
                    println(new StringBuffer().append("switch ( ").append(lookaheadString).append(") {").toString());
                    int i15 = 0;
                    while (i15 < alternativeBlock.alternatives.size()) {
                        Alternative alternativeAt2 = alternativeBlock.getAlternativeAt(i15);
                        if (suitableForCaseExpression(alternativeAt2)) {
                            Lookahead lookahead = alternativeAt2.cache[i12];
                            if (lookahead.fset.degree() == 0 && !lookahead.containsEpsilon()) {
                                i10 = i12;
                                this.antlrTool.warning("Alternate omitted due to empty prediction set", this.grammar.getFilename(), alternativeAt2.head.getLine(), alternativeAt2.head.getColumn());
                            } else {
                                i10 = i12;
                                genCases(lookahead.fset, alternativeAt2.head.getLine());
                                println("{", alternativeAt2.head.getLine());
                                this.tabs++;
                                genAlt(alternativeAt2, alternativeBlock);
                                println("break;", NO_MAPPING);
                                this.tabs--;
                                println("}", NO_MAPPING);
                            }
                        } else {
                            i10 = i12;
                        }
                        i15++;
                        i12 = i10;
                    }
                    i2 = i12;
                    println("default:");
                    this.tabs++;
                    i3 = i2;
                } else {
                    i2 = 1;
                    i3 = 0;
                }
                int i16 = this.grammar instanceof LexerGrammar ? this.grammar.maxk : 0;
                int i17 = 0;
                int i18 = 0;
                while (i16 >= 0) {
                    try {
                        if (this.DEBUG_CODE_GENERATOR) {
                            i5 = i3;
                            System.out.println(new StringBuffer().append("checking depth ").append(i16).toString());
                        } else {
                            i5 = i3;
                        }
                        int i19 = 0;
                        while (i19 < alternativeBlock.alternatives.size()) {
                            Alternative alternativeAt3 = alternativeBlock.getAlternativeAt(i19);
                            if (this.DEBUG_CODE_GENERATOR) {
                                i6 = i17;
                                i7 = i18;
                                System.out.println(new StringBuffer().append("genAlt: ").append(i19).toString());
                            } else {
                                i6 = i17;
                                i7 = i18;
                            }
                            if (i5 != 0 && suitableForCaseExpression(alternativeAt3)) {
                                if (this.DEBUG_CODE_GENERATOR) {
                                    System.out.println("ignoring alt because it was in the switch");
                                }
                            } else {
                                if (this.grammar instanceof LexerGrammar) {
                                    int i20 = alternativeAt3.lookaheadDepth;
                                    if (i20 == Integer.MAX_VALUE) {
                                        i20 = this.grammar.maxk;
                                    }
                                    for (int i21 = i2; i20 >= i21 && alternativeAt3.cache[i20].containsEpsilon(); i21 = 1) {
                                        i20--;
                                    }
                                    if (i20 != i16) {
                                        if (this.DEBUG_CODE_GENERATOR) {
                                            System.out.println(new StringBuffer().append("ignoring alt because effectiveDepth!=altDepth;").append(i20).append("!=").append(i16).toString());
                                        }
                                    } else {
                                        lookaheadIsEmpty = lookaheadIsEmpty(alternativeAt3, i20);
                                        lookaheadTestExpression = getLookaheadTestExpression(alternativeAt3, i20);
                                    }
                                } else {
                                    lookaheadIsEmpty = lookaheadIsEmpty(alternativeAt3, this.grammar.maxk);
                                    lookaheadTestExpression = getLookaheadTestExpression(alternativeAt3, this.grammar.maxk);
                                }
                                int i22 = this.defaultLine;
                                i8 = i19;
                                try {
                                    this.defaultLine = alternativeAt3.head.getLine();
                                    i9 = i16;
                                    boolean z5 = lookaheadIsEmpty;
                                    str2 = str;
                                    i4 = i11;
                                    if (alternativeAt3.cache[1].fset.degree() > 127) {
                                        try {
                                            if (suitableForCaseExpression(alternativeAt3)) {
                                                if (i6 == 0) {
                                                    println(new StringBuffer().append("if ").append(lookaheadTestExpression).append(" {").toString());
                                                } else {
                                                    println(new StringBuffer().append("else if ").append(lookaheadTestExpression).append(" {").toString());
                                                }
                                                javaBlockFinishingInfo2 = javaBlockFinishingInfo3;
                                                z2 = z4;
                                                str3 = str4;
                                                i18 = i7;
                                                try {
                                                    this.defaultLine = i22;
                                                    i17 = i6 + 1;
                                                    this.tabs++;
                                                    genAlt(alternativeAt3, alternativeBlock);
                                                    this.tabs--;
                                                    println("}");
                                                    i19 = i8 + 1;
                                                    i16 = i9;
                                                    str4 = str3;
                                                    javaBlockFinishingInfo3 = javaBlockFinishingInfo2;
                                                    str = str2;
                                                    i11 = i4;
                                                    z4 = z2;
                                                    i2 = 1;
                                                } catch (Throwable th) {
                                                    th = th;
                                                    i = i4;
                                                    this.defaultLine = i;
                                                    throw th;
                                                }
                                            }
                                        } catch (Throwable th2) {
                                            th = th2;
                                            this.defaultLine = i22;
                                            throw th;
                                        }
                                    }
                                    if (z5 && alternativeAt3.semPred == null && alternativeAt3.synPred == null) {
                                        if (i6 == 0) {
                                            println(str4);
                                        } else {
                                            println("else {");
                                        }
                                        javaBlockFinishingInfo3.needAnErrorClause = false;
                                        javaBlockFinishingInfo2 = javaBlockFinishingInfo3;
                                        z2 = z4;
                                        str3 = str4;
                                        i18 = i7;
                                        this.defaultLine = i22;
                                        i17 = i6 + 1;
                                        this.tabs++;
                                        genAlt(alternativeAt3, alternativeBlock);
                                        this.tabs--;
                                        println("}");
                                        i19 = i8 + 1;
                                        i16 = i9;
                                        str4 = str3;
                                        javaBlockFinishingInfo3 = javaBlockFinishingInfo2;
                                        str = str2;
                                        i11 = i4;
                                        z4 = z2;
                                        i2 = 1;
                                    } else {
                                        if (alternativeAt3.semPred != null) {
                                            str3 = str4;
                                            javaBlockFinishingInfo2 = javaBlockFinishingInfo3;
                                            z2 = z4;
                                            String processActionForSpecialSymbols = processActionForSpecialSymbols(alternativeAt3.semPred, alternativeBlock.line, this.currentRule, new ActionTransInfo());
                                            if (((this.grammar instanceof ParserGrammar) || (this.grammar instanceof LexerGrammar)) && this.grammar.debuggingOutput) {
                                                lookaheadTestExpression = new StringBuffer().append("(").append(lookaheadTestExpression).append("&& fireSemanticPredicateEvaluated(antlr.debug.SemanticPredicateEvent.PREDICTING,").append(addSemPred(this.charFormatter.escapeString(processActionForSpecialSymbols))).append(",").append(processActionForSpecialSymbols).append("))").toString();
                                            } else {
                                                lookaheadTestExpression = new StringBuffer().append("(").append(lookaheadTestExpression).append("&&(").append(processActionForSpecialSymbols).append("))").toString();
                                            }
                                        } else {
                                            javaBlockFinishingInfo2 = javaBlockFinishingInfo3;
                                            z2 = z4;
                                            str3 = str4;
                                        }
                                        if (i6 > 0) {
                                            if (alternativeAt3.synPred != null) {
                                                println("else {", alternativeAt3.synPred.getLine());
                                                this.tabs++;
                                                genSynPred(alternativeAt3.synPred, lookaheadTestExpression);
                                                i18 = i7 + 1;
                                                this.defaultLine = i22;
                                                i17 = i6 + 1;
                                                this.tabs++;
                                                genAlt(alternativeAt3, alternativeBlock);
                                                this.tabs--;
                                                println("}");
                                                i19 = i8 + 1;
                                                i16 = i9;
                                                str4 = str3;
                                                javaBlockFinishingInfo3 = javaBlockFinishingInfo2;
                                                str = str2;
                                                i11 = i4;
                                                z4 = z2;
                                                i2 = 1;
                                            } else {
                                                println(new StringBuffer().append("else if ").append(lookaheadTestExpression).append(" {").toString());
                                            }
                                        } else if (alternativeAt3.synPred != null) {
                                            genSynPred(alternativeAt3.synPred, lookaheadTestExpression);
                                        } else {
                                            if (this.grammar instanceof TreeWalkerGrammar) {
                                                println("if (_t==null) _t=ASTNULL;");
                                            }
                                            println(new StringBuffer().append("if ").append(lookaheadTestExpression).append(" {").toString());
                                        }
                                        i18 = i7;
                                        this.defaultLine = i22;
                                        i17 = i6 + 1;
                                        this.tabs++;
                                        genAlt(alternativeAt3, alternativeBlock);
                                        this.tabs--;
                                        println("}");
                                        i19 = i8 + 1;
                                        i16 = i9;
                                        str4 = str3;
                                        javaBlockFinishingInfo3 = javaBlockFinishingInfo2;
                                        str = str2;
                                        i11 = i4;
                                        z4 = z2;
                                        i2 = 1;
                                    }
                                } catch (Throwable th3) {
                                    th = th3;
                                }
                            }
                            i8 = i19;
                            i4 = i11;
                            javaBlockFinishingInfo2 = javaBlockFinishingInfo3;
                            i9 = i16;
                            z2 = z4;
                            str2 = str;
                            str3 = str4;
                            i17 = i6;
                            i18 = i7;
                            i19 = i8 + 1;
                            i16 = i9;
                            str4 = str3;
                            javaBlockFinishingInfo3 = javaBlockFinishingInfo2;
                            str = str2;
                            i11 = i4;
                            z4 = z2;
                            i2 = 1;
                        }
                        i16--;
                        i3 = i5;
                        i2 = 1;
                    } catch (Throwable th4) {
                        th = th4;
                        i4 = i11;
                    }
                }
                int i23 = i3;
                int i24 = i11;
                JavaBlockFinishingInfo javaBlockFinishingInfo4 = javaBlockFinishingInfo3;
                boolean z6 = z4;
                for (int i25 = 1; i25 <= i18; i25++) {
                    str = new StringBuffer().append(str).append("}").toString();
                }
                this.genAST = z3;
                this.saveText = z6;
                if (i23 != 0) {
                    this.tabs--;
                    javaBlockFinishingInfo = javaBlockFinishingInfo4;
                    javaBlockFinishingInfo.postscript = new StringBuffer().append(str).append("}").toString();
                    javaBlockFinishingInfo.generatedSwitch = true;
                    javaBlockFinishingInfo.generatedAnIf = i17 > 0;
                } else {
                    javaBlockFinishingInfo = javaBlockFinishingInfo4;
                    javaBlockFinishingInfo.postscript = str;
                    javaBlockFinishingInfo.generatedSwitch = false;
                    javaBlockFinishingInfo.generatedAnIf = i17 > 0;
                }
                this.defaultLine = i24;
                return javaBlockFinishingInfo;
            }
            this.defaultLine = i11;
            return javaBlockFinishingInfo3;
        } catch (Throwable th5) {
            th = th5;
            i = i11;
        }
    }

    private static boolean suitableForCaseExpression(Alternative alternative) {
        return alternative.lookaheadDepth == 1 && alternative.semPred == null && !alternative.cache[1].containsEpsilon() && alternative.cache[1].fset.degree() <= 127;
    }

    private void genElementAST(AlternativeElement alternativeElement) {
        String str;
        String str2;
        int i = this.defaultLine;
        try {
            this.defaultLine = alternativeElement.getLine();
            if ((this.grammar instanceof TreeWalkerGrammar) && !this.grammar.buildAST) {
                if (alternativeElement.getLabel() == null) {
                    String str3 = this.lt1Value;
                    String stringBuffer = new StringBuffer("tmp").append(this.astVarNumber).append("_AST").toString();
                    this.astVarNumber++;
                    mapTreeVariable(alternativeElement, stringBuffer);
                    println(new StringBuffer().append(this.labeledElementASTType).append(" ").append(stringBuffer).append("_in = ").append(str3).append(";").toString());
                }
            } else if (this.grammar.buildAST && this.syntacticPredLevel == 0) {
                boolean z = this.genAST && !(alternativeElement.getLabel() == null && alternativeElement.getAutoGenType() == 3);
                if (alternativeElement.getAutoGenType() != 3 && (alternativeElement instanceof TokenRefElement)) {
                    z = true;
                }
                boolean z2 = this.grammar.hasSyntacticPredicate;
                if (alternativeElement.getLabel() != null) {
                    str2 = alternativeElement.getLabel();
                    str = alternativeElement.getLabel();
                } else {
                    String str4 = this.lt1Value;
                    String stringBuffer2 = new StringBuffer("tmp").append(this.astVarNumber).toString();
                    this.astVarNumber++;
                    str = stringBuffer2;
                    str2 = str4;
                }
                if (z) {
                    if (alternativeElement instanceof GrammarAtom) {
                        GrammarAtom grammarAtom = (GrammarAtom) alternativeElement;
                        if (grammarAtom.getASTNodeType() != null) {
                            genASTDeclaration(alternativeElement, str, grammarAtom.getASTNodeType());
                        } else {
                            genASTDeclaration(alternativeElement, str, this.labeledElementASTType);
                        }
                    } else {
                        genASTDeclaration(alternativeElement, str, this.labeledElementASTType);
                    }
                }
                String stringBuffer3 = new StringBuffer().append(str).append("_AST").toString();
                mapTreeVariable(alternativeElement, stringBuffer3);
                if (this.grammar instanceof TreeWalkerGrammar) {
                    println(new StringBuffer().append(this.labeledElementASTType).append(" ").append(stringBuffer3).append("_in = null;").toString());
                }
                if (alternativeElement.getLabel() != null) {
                    if (alternativeElement instanceof GrammarAtom) {
                        println(new StringBuffer().append(stringBuffer3).append(" = ").append(getASTCreateString((GrammarAtom) alternativeElement, str2)).append(";").toString());
                    } else {
                        println(new StringBuffer().append(stringBuffer3).append(" = ").append(getASTCreateString(str2)).append(";").toString());
                    }
                }
                if (alternativeElement.getLabel() == null && z) {
                    String str5 = this.lt1Value;
                    if (alternativeElement instanceof GrammarAtom) {
                        println(new StringBuffer().append(stringBuffer3).append(" = ").append(getASTCreateString((GrammarAtom) alternativeElement, str5)).append(";").toString());
                    } else {
                        println(new StringBuffer().append(stringBuffer3).append(" = ").append(getASTCreateString(str5)).append(";").toString());
                    }
                    if (this.grammar instanceof TreeWalkerGrammar) {
                        println(new StringBuffer().append(stringBuffer3).append("_in = ").append(str5).append(";").toString());
                    }
                }
                if (this.genAST) {
                    int autoGenType = alternativeElement.getAutoGenType();
                    if (autoGenType == 1) {
                        println(new StringBuffer("astFactory.addASTChild(currentAST, ").append(stringBuffer3).append(");").toString());
                    } else if (autoGenType == 2) {
                        println(new StringBuffer("astFactory.makeASTRoot(currentAST, ").append(stringBuffer3).append(");").toString());
                    }
                }
            }
        } finally {
            this.defaultLine = i;
        }
    }

    private void genErrorCatchForElement(AlternativeElement alternativeElement) {
        if (alternativeElement.getLabel() != null) {
            String str = alternativeElement.enclosingRuleName;
            if (this.grammar instanceof LexerGrammar) {
                str = CodeGenerator.encodeLexerRuleName(alternativeElement.enclosingRuleName);
            }
            RuleSymbol ruleSymbol = (RuleSymbol) this.grammar.getSymbol(str);
            if (ruleSymbol == null) {
                this.antlrTool.panic("Enclosing rule not found!");
            }
            ExceptionSpec findExceptionSpec = ruleSymbol.block.findExceptionSpec(alternativeElement.getLabel());
            if (findExceptionSpec != null) {
                this.tabs--;
                println("}", alternativeElement.getLine());
                genErrorHandler(findExceptionSpec);
            }
        }
    }

    private void genErrorHandler(ExceptionSpec exceptionSpec) {
        for (int i = 0; i < exceptionSpec.handlers.size(); i++) {
            ExceptionHandler exceptionHandler = (ExceptionHandler) exceptionSpec.handlers.elementAt(i);
            int i2 = this.defaultLine;
            try {
                this.defaultLine = exceptionHandler.action.getLine();
                println(new StringBuffer().append("catch (").append(exceptionHandler.exceptionTypeAndName.getText()).append(") {").toString(), exceptionHandler.exceptionTypeAndName.getLine());
                this.tabs++;
                if (this.grammar.hasSyntacticPredicate) {
                    println("if (inputState.guessing==0) {");
                    this.tabs++;
                }
                printAction(processActionForSpecialSymbols(exceptionHandler.action.getText(), exceptionHandler.action.getLine(), this.currentRule, new ActionTransInfo()));
                if (this.grammar.hasSyntacticPredicate) {
                    this.tabs--;
                    println("} else {");
                    this.tabs++;
                    println(new StringBuffer().append("throw ").append(extractIdOfAction(exceptionHandler.exceptionTypeAndName)).append(";").toString());
                    this.tabs--;
                    println("}");
                }
                this.tabs--;
                println("}");
                this.defaultLine = i2;
            } catch (Throwable th) {
                this.defaultLine = i2;
                throw th;
            }
        }
    }

    private void genErrorTryForElement(AlternativeElement alternativeElement) {
        if (alternativeElement.getLabel() != null) {
            String str = alternativeElement.enclosingRuleName;
            if (this.grammar instanceof LexerGrammar) {
                str = CodeGenerator.encodeLexerRuleName(alternativeElement.enclosingRuleName);
            }
            RuleSymbol ruleSymbol = (RuleSymbol) this.grammar.getSymbol(str);
            if (ruleSymbol == null) {
                this.antlrTool.panic("Enclosing rule not found!");
            }
            if (ruleSymbol.block.findExceptionSpec(alternativeElement.getLabel()) != null) {
                println("try { // for error handling", alternativeElement.getLine());
                this.tabs++;
            }
        }
    }

    protected void genASTDeclaration(AlternativeElement alternativeElement) {
        genASTDeclaration(alternativeElement, this.labeledElementASTType);
    }

    protected void genASTDeclaration(AlternativeElement alternativeElement, String str) {
        genASTDeclaration(alternativeElement, alternativeElement.getLabel(), str);
    }

    protected void genASTDeclaration(AlternativeElement alternativeElement, String str, String str2) {
        if (this.declaredASTVariables.contains(alternativeElement)) {
            return;
        }
        println(new StringBuffer().append(str2).append(" ").append(str).append("_AST = null;").toString());
        this.declaredASTVariables.put(alternativeElement, alternativeElement);
    }

    protected void genHeader() {
        println(new StringBuffer("// $ANTLR ").append(Tool.version).append(": \"").append(this.antlrTool.fileMinusPath(this.antlrTool.grammarFile)).append("\" -> \"").append(this.grammar.getClassName()).append(".java\"$").toString(), NO_MAPPING);
    }

    private void genLiteralsTest() {
        println("_ttype = testLiteralsTable(_ttype);");
    }

    private void genLiteralsTestForPartialToken() {
        println("_ttype = testLiteralsTable(new String(text.getBuffer(),_begin,text.length()-_begin),_ttype);");
    }

    protected void genMatch(GrammarAtom grammarAtom) {
        if (grammarAtom instanceof StringLiteralElement) {
            if (this.grammar instanceof LexerGrammar) {
                genMatchUsingAtomText(grammarAtom);
                return;
            } else {
                genMatchUsingAtomTokenType(grammarAtom);
                return;
            }
        }
        if (grammarAtom instanceof CharLiteralElement) {
            if (this.grammar instanceof LexerGrammar) {
                genMatchUsingAtomText(grammarAtom);
                return;
            } else {
                this.antlrTool.error(new StringBuffer("cannot ref character literals in grammar: ").append(grammarAtom).toString());
                return;
            }
        }
        if (grammarAtom instanceof TokenRefElement) {
            genMatchUsingAtomText(grammarAtom);
        } else if (grammarAtom instanceof WildcardElement) {
            gen((WildcardElement) grammarAtom);
        }
    }

    protected void genMatchUsingAtomText(GrammarAtom grammarAtom) {
        int i = this.defaultLine;
        try {
            this.defaultLine = grammarAtom.getLine();
            String str = "";
            if (this.grammar instanceof TreeWalkerGrammar) {
                str = "_t,";
            }
            if ((this.grammar instanceof LexerGrammar) && (!this.saveText || grammarAtom.getAutoGenType() == 3)) {
                println("_saveIndex=text.length();");
            }
            print(grammarAtom.not ? "matchNot(" : "match(");
            _print(str, NO_MAPPING);
            if (grammarAtom.atomText.equals("EOF")) {
                _print("Token.EOF_TYPE");
            } else {
                _print(grammarAtom.atomText);
            }
            _println(");");
            if ((this.grammar instanceof LexerGrammar) && (!this.saveText || grammarAtom.getAutoGenType() == 3)) {
                println("text.setLength(_saveIndex);");
            }
        } finally {
            this.defaultLine = i;
        }
    }

    protected void genMatchUsingAtomTokenType(GrammarAtom grammarAtom) {
        String str;
        if (!(this.grammar instanceof TreeWalkerGrammar)) {
            str = "";
        } else {
            str = "_t,";
        }
        println(new StringBuffer(grammarAtom.not ? "matchNot(" : "match(").append(new StringBuffer(str).append(getValueString(grammarAtom.getType())).toString()).append(");").toString(), grammarAtom.getLine());
    }

    public void genNextToken() {
        String stringBuffer;
        int i = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            int i2 = 0;
            while (true) {
                if (i2 < this.grammar.rules.size()) {
                    RuleSymbol ruleSymbol = (RuleSymbol) this.grammar.rules.elementAt(i2);
                    if (ruleSymbol.isDefined() && ruleSymbol.access.equals("public")) {
                        RuleBlock createNextTokenRule = MakeGrammar.createNextTokenRule(this.grammar, this.grammar.rules, BaseRecognizer.NEXT_TOKEN_RULE_NAME);
                        RuleSymbol ruleSymbol2 = new RuleSymbol("mnextToken");
                        ruleSymbol2.setDefined();
                        ruleSymbol2.setBlock(createNextTokenRule);
                        ruleSymbol2.access = "private";
                        this.grammar.define(ruleSymbol2);
                        this.grammar.theLLkAnalyzer.deterministic(createNextTokenRule);
                        String str = ((LexerGrammar) this.grammar).filterMode ? ((LexerGrammar) this.grammar).filterRule : null;
                        println("");
                        println("public Token nextToken() throws TokenStreamException {");
                        this.tabs++;
                        println("Token theRetToken=null;");
                        _println("tryAgain:");
                        println("for (;;) {");
                        this.tabs++;
                        println("Token _token = null;");
                        println("int _ttype = Token.INVALID_TYPE;");
                        if (((LexerGrammar) this.grammar).filterMode) {
                            println("setCommitToPath(false);");
                            if (str != null) {
                                boolean isDefined = this.grammar.isDefined(CodeGenerator.encodeLexerRuleName(str));
                                Grammar grammar = this.grammar;
                                if (!isDefined) {
                                    grammar.antlrTool.error(new StringBuffer().append("Filter rule ").append(str).append(" does not exist in this lexer").toString());
                                } else {
                                    RuleSymbol ruleSymbol3 = (RuleSymbol) grammar.getSymbol(CodeGenerator.encodeLexerRuleName(str));
                                    if (!ruleSymbol3.isDefined()) {
                                        this.grammar.antlrTool.error(new StringBuffer().append("Filter rule ").append(str).append(" does not exist in this lexer").toString());
                                    } else if (ruleSymbol3.access.equals("public")) {
                                        this.grammar.antlrTool.error(new StringBuffer().append("Filter rule ").append(str).append(" must be protected").toString());
                                    }
                                }
                                println("int _m;");
                                println("_m = mark();");
                            }
                        }
                        println("resetText();");
                        println("try {   // for char stream error handling");
                        this.tabs++;
                        println("try {   // for lexical error handling");
                        this.tabs++;
                        for (int i3 = 0; i3 < createNextTokenRule.getAlternatives().size(); i3++) {
                            Alternative alternativeAt = createNextTokenRule.getAlternativeAt(i3);
                            if (alternativeAt.cache[1].containsEpsilon()) {
                                this.antlrTool.warning(new StringBuffer().append("public lexical rule ").append(CodeGenerator.decodeLexerRuleName(((RuleRefElement) alternativeAt.head).targetRule)).append(" is optional (can match \"nothing\")").toString());
                            }
                        }
                        String property = System.getProperty("line.separator");
                        JavaBlockFinishingInfo genCommonBlock = genCommonBlock(createNextTokenRule, false);
                        String stringBuffer2 = new StringBuffer().append("if (LA(1)==EOF_CHAR) {uponEOF(); _returnToken = makeToken(Token.EOF_TYPE);}").append(property).append("\t\t\t\t").toString();
                        if (!((LexerGrammar) this.grammar).filterMode) {
                            stringBuffer = new StringBuffer().append(stringBuffer2).append("else {").append(this.throwNoViable).append("}").toString();
                        } else if (str == null) {
                            stringBuffer = new StringBuffer().append(stringBuffer2).append("else {consume(); continue tryAgain;}").toString();
                        } else {
                            stringBuffer = new StringBuffer().append(stringBuffer2).append("else {").append(property).append("\t\t\t\t\tcommit();").append(property).append("\t\t\t\t\ttry {m").append(str).append("(false);}").append(property).append("\t\t\t\t\tcatch(RecognitionException e) {").append(property).append("\t\t\t\t\t\t// catastrophic failure").append(property).append("\t\t\t\t\t\treportError(e);").append(property).append("\t\t\t\t\t\tconsume();").append(property).append("\t\t\t\t\t}").append(property).append("\t\t\t\t\tcontinue tryAgain;").append(property).append("\t\t\t\t}").toString();
                        }
                        genBlockFinish(genCommonBlock, stringBuffer, createNextTokenRule.getLine());
                        if (((LexerGrammar) this.grammar).filterMode && str != null) {
                            println("commit();");
                        }
                        println("if ( _returnToken==null ) continue tryAgain; // found SKIP token");
                        println("_ttype = _returnToken.getType();");
                        if (((LexerGrammar) this.grammar).getTestLiterals()) {
                            genLiteralsTest();
                        }
                        println("_returnToken.setType(_ttype);");
                        println("return _returnToken;");
                        this.tabs--;
                        println("}");
                        println("catch (RecognitionException e) {");
                        this.tabs++;
                        if (((LexerGrammar) this.grammar).filterMode) {
                            if (str == null) {
                                println("if ( !getCommitToPath() ) {consume(); continue tryAgain;}");
                            } else {
                                println("if ( !getCommitToPath() ) {");
                                this.tabs++;
                                println("rewind(_m);");
                                println("resetText();");
                                println(new StringBuffer().append("try {m").append(str).append("(false);}").toString());
                                println("catch(RecognitionException ee) {");
                                println("\t// horrendous failure: error in filter rule");
                                println("\treportError(ee);");
                                println("\tconsume();");
                                println("}");
                                println("continue tryAgain;");
                                this.tabs--;
                                println("}");
                            }
                        }
                        if (createNextTokenRule.getDefaultErrorHandler()) {
                            println("reportError(e);");
                            println("consume();");
                        } else {
                            println("throw new TokenStreamRecognitionException(e);");
                        }
                        this.tabs--;
                        println("}");
                        this.tabs--;
                        println("}");
                        println("catch (CharStreamException cse) {");
                        println("\tif ( cse instanceof CharStreamIOException ) {");
                        println("\t\tthrow new TokenStreamIOException(((CharStreamIOException)cse).io);");
                        println("\t}");
                        println("\telse {");
                        println("\t\tthrow new TokenStreamException(cse.getMessage());");
                        println("\t}");
                        println("}");
                        this.tabs--;
                        println("}");
                        this.tabs--;
                        println("}");
                        println("");
                    } else {
                        i2++;
                    }
                } else {
                    println("");
                    println("public Token nextToken() throws TokenStreamException {");
                    println("\ttry {uponEOF();}");
                    println("\tcatch(CharStreamIOException csioe) {");
                    println("\t\tthrow new TokenStreamIOException(csioe.io);");
                    println("\t}");
                    println("\tcatch(CharStreamException cse) {");
                    println("\t\tthrow new TokenStreamException(cse.getMessage());");
                    println("\t}");
                    println("\treturn new CommonToken(Token.EOF_TYPE, \"\");");
                    println("}");
                    println("");
                    break;
                }
            }
        } finally {
            this.defaultLine = i;
        }
    }

    public void genRule(RuleSymbol ruleSymbol, boolean z, int i) {
        int i2;
        String str;
        boolean z2;
        int i3;
        String str2;
        String str3;
        String str4;
        RuleSymbol ruleSymbol2;
        int i4;
        this.tabs = 1;
        if (this.DEBUG_CODE_GENERATOR) {
            System.out.println(new StringBuffer("genRule(").append(ruleSymbol.getId()).append(")").toString());
        }
        if (!ruleSymbol.isDefined()) {
            this.antlrTool.error(new StringBuffer("undefined rule: ").append(ruleSymbol.getId()).toString());
            return;
        }
        RuleBlock block = ruleSymbol.getBlock();
        int i5 = this.defaultLine;
        try {
            this.defaultLine = block.getLine();
            this.currentRule = block;
            this.currentASTResult = ruleSymbol.getId();
            this.declaredASTVariables.clear();
            boolean z3 = this.genAST;
            this.genAST = z3 && block.getAutoGen();
            this.saveText = block.getAutoGen();
            if (ruleSymbol.comment != null) {
                _println(ruleSymbol.comment);
            }
            try {
                print(new StringBuffer().append(ruleSymbol.access).append(" final ").toString());
                if (block.returnAction != null) {
                    z2 = z3;
                    str = "return ";
                    _print(new StringBuffer().append(extractTypeOfAction(block.returnAction, block.getLine(), block.getColumn())).append(" ").toString());
                } else {
                    str = "return ";
                    z2 = z3;
                    _print("void ");
                }
                _print(new StringBuffer().append(ruleSymbol.getId()).append("(").toString());
                _print(this.commonExtraParams);
                if (this.commonExtraParams.length() != 0 && block.argAction != null) {
                    _print(",");
                }
                if (block.argAction != null) {
                    _println("");
                    this.tabs++;
                    println(block.argAction);
                    this.tabs--;
                    print(")");
                } else {
                    _print(")");
                }
                _print(new StringBuffer(" throws ").append(this.exceptionThrown).toString());
                if (this.grammar instanceof ParserGrammar) {
                    _print(", TokenStreamException");
                } else if (this.grammar instanceof LexerGrammar) {
                    _print(", CharStreamException, TokenStreamException");
                }
                if (block.throwsSpec != null) {
                    if (this.grammar instanceof LexerGrammar) {
                        this.antlrTool.error(new StringBuffer("user-defined throws spec not allowed (yet) for lexer rule ").append(block.ruleName).toString());
                    } else {
                        _print(new StringBuffer(", ").append(block.throwsSpec).toString());
                    }
                }
                _println(" {");
                this.tabs++;
                if (block.returnAction != null) {
                    println(new StringBuffer().append(block.returnAction).append(";").toString());
                }
                println(this.commonLocalVars);
                if (this.grammar.traceRules) {
                    if (this.grammar instanceof TreeWalkerGrammar) {
                        println(new StringBuffer("traceIn(\"").append(ruleSymbol.getId()).append("\",_t);").toString());
                    } else {
                        println(new StringBuffer("traceIn(\"").append(ruleSymbol.getId()).append("\");").toString());
                    }
                }
                if (this.grammar instanceof LexerGrammar) {
                    if (ruleSymbol.getId().equals("mEOF")) {
                        println("_ttype = Token.EOF_TYPE;");
                    } else {
                        println(new StringBuffer("_ttype = ").append(ruleSymbol.getId().substring(1)).append(";").toString());
                    }
                    println("int _saveIndex;");
                }
                if (this.grammar.debuggingOutput) {
                    if (this.grammar instanceof ParserGrammar) {
                        println(new StringBuffer("fireEnterRule(").append(i).append(",0);").toString());
                    } else if (this.grammar instanceof LexerGrammar) {
                        println(new StringBuffer("fireEnterRule(").append(i).append(",_ttype);").toString());
                    }
                }
                if (this.grammar.debuggingOutput || this.grammar.traceRules) {
                    println("try { // debugging");
                    this.tabs++;
                }
                if (this.grammar instanceof TreeWalkerGrammar) {
                    println(new StringBuffer().append(this.labeledElementASTType).append(" ").append(ruleSymbol.getId()).append("_AST_in = (_t == ASTNULL) ? null : (").append(this.labeledElementASTType).append(")_t;").toString(), NO_MAPPING);
                }
                if (this.grammar.buildAST) {
                    println("returnAST = null;");
                    println("ASTPair currentAST = new ASTPair();");
                    println(new StringBuffer().append(this.labeledElementASTType).append(" ").append(ruleSymbol.getId()).append("_AST = null;").toString());
                }
                genBlockPreamble(block);
                genBlockInitAction(block);
                println("");
                ExceptionSpec findExceptionSpec = block.findExceptionSpec("");
                if (findExceptionSpec != null || block.getDefaultErrorHandler()) {
                    println("try {      // for error handling");
                    i3 = 1;
                    this.tabs++;
                } else {
                    i3 = 1;
                }
                if (block.alternatives.size() == i3) {
                    Alternative alternativeAt = block.getAlternativeAt(0);
                    String str5 = alternativeAt.semPred;
                    if (str5 != null) {
                        genSemPred(str5, this.currentRule.line);
                    }
                    if (alternativeAt.synPred != null) {
                        str2 = "";
                        str4 = "\");";
                        str3 = "\",_t);";
                        this.antlrTool.warning("Syntactic predicate ignored for single alternative", this.grammar.getFilename(), alternativeAt.synPred.getLine(), alternativeAt.synPred.getColumn());
                    } else {
                        str2 = "";
                        str3 = "\",_t);";
                        str4 = "\");";
                    }
                    genAlt(alternativeAt, block);
                } else {
                    str2 = "";
                    str3 = "\",_t);";
                    str4 = "\");";
                    this.grammar.theLLkAnalyzer.deterministic(block);
                    genBlockFinish(genCommonBlock(block, false), this.throwNoViable, block.getLine());
                }
                if (findExceptionSpec != null || block.getDefaultErrorHandler()) {
                    this.tabs--;
                    println("}");
                }
                if (findExceptionSpec != null) {
                    genErrorHandler(findExceptionSpec);
                } else if (block.getDefaultErrorHandler()) {
                    println(new StringBuffer("catch (").append(this.exceptionThrown).append(" ex) {").toString());
                    this.tabs++;
                    if (this.grammar.hasSyntacticPredicate) {
                        println("if (inputState.guessing==0) {");
                        this.tabs++;
                    }
                    println("reportError(ex);");
                    if (!(this.grammar instanceof TreeWalkerGrammar)) {
                        println(new StringBuffer("recover(ex,").append(getBitsetName(markBitsetForGen(this.grammar.theLLkAnalyzer.FOLLOW(1, block.endNode).fset))).append(");").toString());
                    } else {
                        println("if (_t!=null) {_t = _t.getNextSibling();}");
                    }
                    if (this.grammar.hasSyntacticPredicate) {
                        this.tabs--;
                        println("} else {");
                        println("  throw ex;");
                        println("}");
                    }
                    this.tabs--;
                    println("}");
                }
                if (this.grammar.buildAST) {
                    println(new StringBuffer("returnAST = ").append(ruleSymbol.getId()).append("_AST;").toString());
                }
                if (this.grammar instanceof TreeWalkerGrammar) {
                    println("_retTree = _t;");
                }
                if (block.getTestLiterals()) {
                    ruleSymbol2 = ruleSymbol;
                    if (ruleSymbol2.access.equals("protected")) {
                        genLiteralsTestForPartialToken();
                    } else {
                        genLiteralsTest();
                    }
                } else {
                    ruleSymbol2 = ruleSymbol;
                }
                if (this.grammar instanceof LexerGrammar) {
                    println("if ( _createToken && _token==null && _ttype!=Token.SKIP ) {");
                    println("\t_token = makeToken(_ttype);");
                    println("\t_token.setText(new String(text.getBuffer(), _begin, text.length()-_begin));");
                    println("}");
                    println("_returnToken = _token;");
                }
                if (block.returnAction != null) {
                    println(new StringBuffer(str).append(extractIdOfAction(block.returnAction, block.getLine(), block.getColumn())).append(";").toString());
                }
                if (this.grammar.debuggingOutput || this.grammar.traceRules) {
                    this.tabs--;
                    println("} finally { // debugging");
                    this.tabs++;
                    if (this.grammar.debuggingOutput) {
                        if (this.grammar instanceof ParserGrammar) {
                            println(new StringBuffer("fireExitRule(").append(i).append(",0);").toString());
                        } else if (this.grammar instanceof LexerGrammar) {
                            println(new StringBuffer("fireExitRule(").append(i).append(",_ttype);").toString());
                        }
                    }
                    if (this.grammar.traceRules) {
                        if (this.grammar instanceof TreeWalkerGrammar) {
                            println(new StringBuffer("traceOut(\"").append(ruleSymbol2.getId()).append(str3).toString());
                        } else {
                            println(new StringBuffer("traceOut(\"").append(ruleSymbol2.getId()).append(str4).toString());
                        }
                    }
                    i4 = 1;
                    this.tabs--;
                    println("}");
                } else {
                    i4 = 1;
                }
                this.tabs -= i4;
                println("}");
                println(str2);
                this.genAST = z2;
                this.defaultLine = i5;
            } catch (Throwable th) {
                th = th;
                i2 = i5;
                this.defaultLine = i2;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            i2 = i5;
        }
    }

    private void GenRuleInvocation(RuleRefElement ruleRefElement) {
        int i = this.defaultLine;
        try {
            this.defaultLine = ruleRefElement.getLine();
            getPrintWriterManager().startSingleSourceLineMapping(ruleRefElement.getLine());
            _print(new StringBuffer().append(ruleRefElement.targetRule).append("(").toString());
            getPrintWriterManager().endMapping();
            if (this.grammar instanceof LexerGrammar) {
                if (ruleRefElement.getLabel() != null) {
                    _print("true");
                } else {
                    _print("false");
                }
                if (this.commonExtraArgs.length() != 0 || ruleRefElement.args != null) {
                    _print(",");
                }
            }
            _print(this.commonExtraArgs);
            if (this.commonExtraArgs.length() != 0 && ruleRefElement.args != null) {
                _print(",");
            }
            RuleSymbol ruleSymbol = (RuleSymbol) this.grammar.getSymbol(ruleRefElement.targetRule);
            if (ruleRefElement.args != null) {
                ActionTransInfo actionTransInfo = new ActionTransInfo();
                String processActionForSpecialSymbols = processActionForSpecialSymbols(ruleRefElement.args, 0, this.currentRule, actionTransInfo);
                if (actionTransInfo.assignToRoot || actionTransInfo.refRuleRoot != null) {
                    this.antlrTool.error(new StringBuffer("Arguments of rule reference '").append(ruleRefElement.targetRule).append("' cannot set or ref #").append(this.currentRule.getRuleName()).toString(), this.grammar.getFilename(), ruleRefElement.getLine(), ruleRefElement.getColumn());
                }
                _print(processActionForSpecialSymbols);
                if (ruleSymbol.block.argAction == null) {
                    this.antlrTool.warning(new StringBuffer("Rule '").append(ruleRefElement.targetRule).append("' accepts no arguments").toString(), this.grammar.getFilename(), ruleRefElement.getLine(), ruleRefElement.getColumn());
                }
            } else if (ruleSymbol.block.argAction != null) {
                this.antlrTool.warning(new StringBuffer("Missing parameters on reference to rule ").append(ruleRefElement.targetRule).toString(), this.grammar.getFilename(), ruleRefElement.getLine(), ruleRefElement.getColumn());
            }
            _println(");");
            if (this.grammar instanceof TreeWalkerGrammar) {
                println("_t = _retTree;");
            }
        } finally {
            this.defaultLine = i;
        }
    }

    protected void genSemPred(String str, int i) {
        String processActionForSpecialSymbols = processActionForSpecialSymbols(str, i, this.currentRule, new ActionTransInfo());
        String escapeString = this.charFormatter.escapeString(processActionForSpecialSymbols);
        if (this.grammar.debuggingOutput && ((this.grammar instanceof ParserGrammar) || (this.grammar instanceof LexerGrammar))) {
            processActionForSpecialSymbols = new StringBuffer("fireSemanticPredicateEvaluated(antlr.debug.SemanticPredicateEvent.VALIDATING,").append(addSemPred(escapeString)).append(",").append(processActionForSpecialSymbols).append(")").toString();
        }
        println(new StringBuffer("if (!(").append(processActionForSpecialSymbols).append("))").toString(), i);
        println(new StringBuffer("  throw new SemanticException(\"").append(escapeString).append("\");").toString(), i);
    }

    protected void genSemPredMap() {
        Enumeration elements = this.semPreds.elements();
        println("private String _semPredNames[] = {", NO_MAPPING);
        while (elements.hasMoreElements()) {
            println(new StringBuffer("\"").append(elements.nextElement()).append("\",").toString(), NO_MAPPING);
        }
        println("};", NO_MAPPING);
    }

    protected void genSynPred(SynPredBlock synPredBlock, String str) {
        String str2;
        String str3;
        int i = this.defaultLine;
        try {
            this.defaultLine = synPredBlock.getLine();
            if (this.DEBUG_CODE_GENERATOR) {
                str2 = "if ( synPredMatched";
                str3 = "if (synPredMatched";
                System.out.println(new StringBuffer("gen=>(").append(synPredBlock).append(")").toString());
            } else {
                str2 = "if ( synPredMatched";
                str3 = "if (synPredMatched";
            }
            println(new StringBuffer("boolean synPredMatched").append(synPredBlock.f203ID).append(" = false;").toString());
            if (this.grammar instanceof TreeWalkerGrammar) {
                println("if (_t==null) _t=ASTNULL;");
            }
            println(new StringBuffer("if (").append(str).append(") {").toString());
            this.tabs++;
            if (this.grammar instanceof TreeWalkerGrammar) {
                println(new StringBuffer("AST __t").append(synPredBlock.f203ID).append(" = _t;").toString());
            } else {
                println(new StringBuffer("int _m").append(synPredBlock.f203ID).append(" = mark();").toString());
            }
            println(new StringBuffer("synPredMatched").append(synPredBlock.f203ID).append(" = true;").toString());
            println("inputState.guessing++;");
            if (this.grammar.debuggingOutput && ((this.grammar instanceof ParserGrammar) || (this.grammar instanceof LexerGrammar))) {
                println("fireSyntacticPredicateStarted();");
            }
            this.syntacticPredLevel++;
            println("try {");
            this.tabs++;
            gen(synPredBlock);
            this.tabs--;
            println("}");
            println(new StringBuffer("catch (").append(this.exceptionThrown).append(" pe) {").toString());
            this.tabs++;
            println(new StringBuffer("synPredMatched").append(synPredBlock.f203ID).append(" = false;").toString());
            this.tabs--;
            println("}");
            if (this.grammar instanceof TreeWalkerGrammar) {
                println(new StringBuffer("_t = __t").append(synPredBlock.f203ID).append(";").toString());
            } else {
                println(new StringBuffer("rewind(_m").append(synPredBlock.f203ID).append(");").toString());
            }
            _println("inputState.guessing--;");
            if (this.grammar.debuggingOutput && ((this.grammar instanceof ParserGrammar) || (this.grammar instanceof LexerGrammar))) {
                println(new StringBuffer(str3).append(synPredBlock.f203ID).append(")").toString());
                println("  fireSyntacticPredicateSucceeded();");
                println("else");
                println("  fireSyntacticPredicateFailed();");
            }
            this.syntacticPredLevel--;
            this.tabs--;
            println("}");
            println(new StringBuffer(str2).append(synPredBlock.f203ID).append(" ) {").toString());
        } finally {
            this.defaultLine = i;
        }
    }

    public void genTokenStrings() {
        TokenSymbol tokenSymbol;
        int i = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            println("");
            println("public static final String[] _tokenNames = {");
            this.tabs++;
            Vector vocabulary = this.grammar.tokenManager.getVocabulary();
            for (int i2 = 0; i2 < vocabulary.size(); i2++) {
                String str = (String) vocabulary.elementAt(i2);
                if (str == null) {
                    str = new StringBuffer().append("<").append(String.valueOf(i2)).append(">").toString();
                }
                if (!str.startsWith("\"") && !str.startsWith("<") && (tokenSymbol = this.grammar.tokenManager.getTokenSymbol(str)) != null && tokenSymbol.getParaphrase() != null) {
                    str = StringUtils.stripFrontBack(tokenSymbol.getParaphrase(), "\"", "\"");
                }
                print(this.charFormatter.literalString(str));
                if (i2 != vocabulary.size() - 1) {
                    _print(",");
                }
                _println("");
            }
            this.tabs--;
            println("};");
        } finally {
            this.defaultLine = i;
        }
    }

    protected void genTokenASTNodeMap() {
        TokenSymbol tokenSymbol;
        int i = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            println("");
            println("protected void buildTokenTypeASTClassMap() {");
            this.tabs++;
            Vector vocabulary = this.grammar.tokenManager.getVocabulary();
            int i2 = 0;
            boolean z = false;
            for (int i3 = 0; i3 < vocabulary.size(); i3++) {
                String str = (String) vocabulary.elementAt(i3);
                if (str != null && (tokenSymbol = this.grammar.tokenManager.getTokenSymbol(str)) != null && tokenSymbol.getASTNodeType() != null) {
                    i2++;
                    if (!z) {
                        println("tokenTypeToASTClassMap = new Hashtable();");
                        z = true;
                    }
                    println(new StringBuffer().append("tokenTypeToASTClassMap.put(new Integer(").append(tokenSymbol.getTokenType()).append("), ").append(tokenSymbol.getASTNodeType()).append(".class);").toString());
                }
            }
            if (i2 == 0) {
                println("tokenTypeToASTClassMap=null;");
            }
            this.tabs--;
            println("};");
        } finally {
            this.defaultLine = i;
        }
    }

    protected void genTokenTypes(TokenManager tokenManager) throws IOException {
        int i = this.defaultLine;
        try {
            this.defaultLine = NO_MAPPING;
            this.currentOutput = getPrintWriterManager().setupOutput(this.antlrTool, new StringBuffer().append(tokenManager.getName()).append(TokenTypesFileSuffix).toString());
            this.tabs = 0;
            genHeader();
            try {
                this.defaultLine = this.behavior.getHeaderActionLine("");
                println(this.behavior.getHeaderAction(""));
                this.defaultLine = NO_MAPPING;
                println(new StringBuffer("public interface ").append(tokenManager.getName()).append(TokenTypesFileSuffix).append(" {").toString());
                this.tabs++;
                Vector vocabulary = tokenManager.getVocabulary();
                println("int EOF = 1;");
                println("int NULL_TREE_LOOKAHEAD = 3;");
                for (int i2 = 4; i2 < vocabulary.size(); i2++) {
                    String str = (String) vocabulary.elementAt(i2);
                    if (str != null) {
                        if (str.startsWith("\"")) {
                            StringLiteralSymbol stringLiteralSymbol = (StringLiteralSymbol) tokenManager.getTokenSymbol(str);
                            if (stringLiteralSymbol == null) {
                                this.antlrTool.panic(new StringBuffer().append("String literal ").append(str).append(" not in symbol table").toString());
                            } else if (stringLiteralSymbol.label != null) {
                                println(new StringBuffer().append("int ").append(stringLiteralSymbol.label).append(" = ").append(i2).append(";").toString());
                            } else {
                                String mangleLiteral = mangleLiteral(str);
                                if (mangleLiteral != null) {
                                    println(new StringBuffer().append("int ").append(mangleLiteral).append(" = ").append(i2).append(";").toString());
                                    stringLiteralSymbol.label = mangleLiteral;
                                } else {
                                    println(new StringBuffer().append("// ").append(str).append(" = ").append(i2).toString());
                                }
                            }
                        } else if (!str.startsWith("<")) {
                            println(new StringBuffer().append("int ").append(str).append(" = ").append(i2).append(";").toString());
                        }
                    }
                }
                this.tabs--;
                println("}");
                getPrintWriterManager().finishOutput();
                exitIfError();
            } catch (Throwable th) {
                this.defaultLine = NO_MAPPING;
                throw th;
            }
        } finally {
            this.defaultLine = i;
        }
    }

    @Override // antlr.CodeGenerator
    public String getASTCreateString(Vector vector) {
        if (vector.size() == 0) {
            return "";
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(new StringBuffer("(").append(this.labeledElementASTType).append(")astFactory.make( (new ASTArray(").append(vector.size()).append("))").toString());
        for (int i = 0; i < vector.size(); i++) {
            stringBuffer.append(new StringBuffer(".add(").append(vector.elementAt(i)).append(")").toString());
        }
        stringBuffer.append(")");
        return stringBuffer.toString();
    }

    @Override // antlr.CodeGenerator
    public String getASTCreateString(GrammarAtom grammarAtom, String str) {
        if (grammarAtom != null && grammarAtom.getASTNodeType() != null) {
            return new StringBuffer("(").append(grammarAtom.getASTNodeType()).append(")astFactory.create(").append(str).append(",\"").append(grammarAtom.getASTNodeType()).append("\")").toString();
        }
        return getASTCreateString(str);
    }

    public String getASTCreateString(String str) {
        String str2 = "";
        if (str == null) {
            str = "";
        }
        int i = 0;
        for (int i2 = 0; i2 < str.length(); i2++) {
            if (str.charAt(i2) == ',') {
                i++;
            }
        }
        if (i >= 2) {
            return new StringBuffer("(").append(this.labeledElementASTType).append(")astFactory.create(").append(str).append(")").toString();
        }
        int indexOf = str.indexOf(44);
        str.lastIndexOf(44);
        TokenSymbol tokenSymbol = this.grammar.tokenManager.getTokenSymbol(i > 0 ? str.substring(0, indexOf) : str);
        if (tokenSymbol != null) {
            String aSTNodeType = tokenSymbol.getASTNodeType();
            if (i == 0) {
                str2 = ",\"\"";
            }
            if (aSTNodeType != null) {
                return new StringBuffer("(").append(aSTNodeType).append(")astFactory.create(").append(str).append(str2).append(",\"").append(aSTNodeType).append("\")").toString();
            }
        }
        return this.labeledElementASTType.equals("AST") ? new StringBuffer("astFactory.create(").append(str).append(")").toString() : new StringBuffer("(").append(this.labeledElementASTType).append(")astFactory.create(").append(str).append(")").toString();
    }

    protected String getLookaheadTestExpression(Lookahead[] lookaheadArr, int i) {
        StringBuffer stringBuffer = new StringBuffer(100);
        stringBuffer.append("(");
        int i2 = 1;
        boolean z = true;
        while (i2 <= i) {
            BitSet bitSet = lookaheadArr[i2].fset;
            if (!z) {
                stringBuffer.append(") && (");
            }
            if (lookaheadArr[i2].containsEpsilon()) {
                stringBuffer.append("true");
            } else {
                stringBuffer.append(getLookaheadTestTerm(i2, bitSet));
            }
            i2++;
            z = false;
        }
        stringBuffer.append(")");
        return stringBuffer.toString();
    }

    protected String getLookaheadTestExpression(Alternative alternative, int i) {
        int i2 = alternative.lookaheadDepth;
        if (i2 == Integer.MAX_VALUE) {
            i2 = this.grammar.maxk;
        }
        if (i == 0) {
            return "( true )";
        }
        return new StringBuffer("(").append(getLookaheadTestExpression(alternative.cache, i2)).append(")").toString();
    }

    protected String getLookaheadTestTerm(int i, BitSet bitSet) {
        String lookaheadString = lookaheadString(i);
        int[] array = bitSet.toArray();
        if (elementsAreRange(array)) {
            return getRangeExpression(i, array);
        }
        int degree = bitSet.degree();
        if (degree == 0) {
            return "true";
        }
        if (degree >= this.bitsetTestThreshold) {
            return new StringBuffer().append(getBitsetName(markBitsetForGen(bitSet))).append(".member(").append(lookaheadString).append(")").toString();
        }
        StringBuffer stringBuffer = new StringBuffer();
        for (int i2 = 0; i2 < array.length; i2++) {
            String valueString = getValueString(array[i2]);
            if (i2 > 0) {
                stringBuffer.append("||");
            }
            stringBuffer.append(lookaheadString);
            stringBuffer.append("==");
            stringBuffer.append(valueString);
        }
        return stringBuffer.toString();
    }

    public String getRangeExpression(int i, int[] iArr) {
        if (!elementsAreRange(iArr)) {
            this.antlrTool.panic("getRangeExpression called with non-range");
        }
        return new StringBuffer("(").append(lookaheadString(i)).append(" >= ").append(getValueString(iArr[0])).append(" && ").append(lookaheadString(i)).append(" <= ").append(getValueString(iArr[iArr.length - 1])).append(")").toString();
    }

    private String getValueString(int i) {
        if (this.grammar instanceof LexerGrammar) {
            return this.charFormatter.literalChar(i);
        }
        TokenSymbol tokenSymbolAt = this.grammar.tokenManager.getTokenSymbolAt(i);
        if (tokenSymbolAt == null) {
            return String.valueOf(i);
        }
        String id = tokenSymbolAt.getId();
        if (!(tokenSymbolAt instanceof StringLiteralSymbol)) {
            return id;
        }
        String label = ((StringLiteralSymbol) tokenSymbolAt).getLabel();
        if (label != null) {
            return label;
        }
        String mangleLiteral = mangleLiteral(id);
        return mangleLiteral == null ? String.valueOf(i) : mangleLiteral;
    }

    protected boolean lookaheadIsEmpty(Alternative alternative, int i) {
        int i2 = alternative.lookaheadDepth;
        if (i2 == Integer.MAX_VALUE) {
            i2 = this.grammar.maxk;
        }
        for (int i3 = 1; i3 <= i2 && i3 <= i; i3++) {
            if (alternative.cache[i3].fset.degree() != 0) {
                return false;
            }
        }
        return true;
    }

    private String lookaheadString(int i) {
        if (this.grammar instanceof TreeWalkerGrammar) {
            return "_t.getType()";
        }
        return new StringBuffer("LA(").append(i).append(")").toString();
    }

    private String mangleLiteral(String str) {
        String str2 = this.antlrTool.literalsPrefix;
        for (int i = 1; i < str.length() - 1; i++) {
            if (!Character.isLetter(str.charAt(i)) && str.charAt(i) != '_') {
                return null;
            }
            str2 = new StringBuffer().append(str2).append(str.charAt(i)).toString();
        }
        return this.antlrTool.upperCaseMangledLiterals ? str2.toUpperCase() : str2;
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x003e  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0069 A[SYNTHETIC] */
    @Override // antlr.CodeGenerator
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String mapTreeId(String str, ActionTransInfo actionTransInfo) {
        boolean z;
        StringBuffer stringBuffer;
        StringBuffer append;
        if (this.currentRule == null) {
            return str;
        }
        int i = 0;
        if (this.grammar instanceof TreeWalkerGrammar) {
            z = true;
            if (this.grammar.buildAST) {
                if (str.length() > 3 && str.lastIndexOf("_in") == str.length() - 3) {
                    str = str.substring(0, str.length() - 3);
                }
            }
            while (true) {
                if (i >= this.currentRule.labeledElements.size()) {
                    if (!((AlternativeElement) this.currentRule.labeledElements.elementAt(i)).getLabel().equals(str)) {
                        i++;
                    } else if (!z) {
                        return new StringBuffer().append(str).append("_AST").toString();
                    }
                } else {
                    String str2 = (String) this.treeVariableMap.get(str);
                    if (str2 != null) {
                        if (str2 == NONUNIQUE) {
                            this.antlrTool.error(new StringBuffer("Ambiguous reference to AST element ").append(str).append(" in rule ").append(this.currentRule.getRuleName()).toString());
                            return null;
                        }
                        if (!str2.equals(this.currentRule.getRuleName())) {
                            return z ? new StringBuffer().append(str2).append("_in").toString() : str2;
                        }
                        this.antlrTool.error(new StringBuffer("Ambiguous reference to AST element ").append(str).append(" in rule ").append(this.currentRule.getRuleName()).toString());
                        return null;
                    }
                    if (str.equals(this.currentRule.getRuleName())) {
                        if (z) {
                            stringBuffer = new StringBuffer();
                            append = stringBuffer.append(str).append("_AST_in");
                        } else {
                            stringBuffer = new StringBuffer();
                            append = stringBuffer.append(str).append("_AST");
                        }
                        String stringBuffer2 = append.toString();
                        if (actionTransInfo != null && !z) {
                            actionTransInfo.refRuleRoot = stringBuffer2;
                        }
                        return stringBuffer2;
                    }
                }
            }
            return str;
        }
        z = false;
        while (true) {
            if (i >= this.currentRule.labeledElements.size()) {
            }
            i++;
        }
        return str;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0027  */
    /* JADX WARN: Removed duplicated region for block: B:18:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void mapTreeVariable(AlternativeElement alternativeElement, String str) {
        String str2;
        if (alternativeElement instanceof TreeElement) {
            mapTreeVariable(((TreeElement) alternativeElement).root, str);
            return;
        }
        if (alternativeElement.getLabel() == null) {
            if (alternativeElement instanceof TokenRefElement) {
                str2 = ((TokenRefElement) alternativeElement).atomText;
            } else if (alternativeElement instanceof RuleRefElement) {
                str2 = ((RuleRefElement) alternativeElement).targetRule;
            }
            if (str2 == null) {
                Object obj = this.treeVariableMap.get(str2);
                Hashtable hashtable = this.treeVariableMap;
                if (obj != null) {
                    hashtable.remove(str2);
                    this.treeVariableMap.put(str2, NONUNIQUE);
                    return;
                } else {
                    hashtable.put(str2, str);
                    return;
                }
            }
            return;
        }
        str2 = null;
        if (str2 == null) {
        }
    }

    @Override // antlr.CodeGenerator
    protected String processActionForSpecialSymbols(String str, int i, RuleBlock ruleBlock, ActionTransInfo actionTransInfo) {
        if (str == null || str.length() == 0) {
            return null;
        }
        if (this.grammar == null || ((!this.grammar.buildAST || str.indexOf(35) == -1) && !(this.grammar instanceof TreeWalkerGrammar) && (!((this.grammar instanceof LexerGrammar) || (this.grammar instanceof ParserGrammar)) || str.indexOf(36) == -1))) {
            return str;
        }
        ActionLexer actionLexer = new ActionLexer(str, ruleBlock, this, actionTransInfo);
        actionLexer.setLineOffset(i);
        actionLexer.setFilename(this.grammar.getFilename());
        actionLexer.setTool(this.antlrTool);
        try {
            actionLexer.mACTION(true);
            return actionLexer.getTokenObject().getText();
        } catch (CharStreamException unused) {
            this.antlrTool.panic(new StringBuffer("Error reading action:").append(str).toString());
            return str;
        } catch (RecognitionException e) {
            actionLexer.reportError(e);
            return str;
        } catch (TokenStreamException unused2) {
            this.antlrTool.panic(new StringBuffer("Error reading action:").append(str).toString());
            return str;
        }
    }

    private void setupGrammarParameters(Grammar grammar) {
        Token option;
        String stripFrontBack;
        Token option2;
        String stripFrontBack2;
        if (grammar instanceof ParserGrammar) {
            this.labeledElementASTType = "AST";
            if (grammar.hasOption("ASTLabelType") && (option2 = grammar.getOption("ASTLabelType")) != null && (stripFrontBack2 = StringUtils.stripFrontBack(option2.getText(), "\"", "\"")) != null) {
                this.labeledElementASTType = stripFrontBack2;
            }
            this.labeledElementType = "Token ";
            this.labeledElementInit = "null";
            this.commonExtraArgs = "";
            this.commonExtraParams = "";
            this.commonLocalVars = "";
            this.lt1Value = "LT(1)";
            this.exceptionThrown = "RecognitionException";
            this.throwNoViable = "throw new NoViableAltException(LT(1), getFilename());";
            return;
        }
        if (grammar instanceof LexerGrammar) {
            this.labeledElementType = "char ";
            this.labeledElementInit = "'\\0'";
            this.commonExtraArgs = "";
            this.commonExtraParams = "boolean _createToken";
            this.commonLocalVars = "int _ttype; Token _token=null; int _begin=text.length();";
            this.lt1Value = "LA(1)";
            this.exceptionThrown = "RecognitionException";
            this.throwNoViable = "throw new NoViableAltForCharException((char)LA(1), getFilename(), getLine(), getColumn());";
            return;
        }
        if (grammar instanceof TreeWalkerGrammar) {
            this.labeledElementASTType = "AST";
            this.labeledElementType = "AST";
            if (grammar.hasOption("ASTLabelType") && (option = grammar.getOption("ASTLabelType")) != null && (stripFrontBack = StringUtils.stripFrontBack(option.getText(), "\"", "\"")) != null) {
                this.labeledElementASTType = stripFrontBack;
                this.labeledElementType = stripFrontBack;
            }
            if (!grammar.hasOption("ASTLabelType")) {
                grammar.setOption("ASTLabelType", new Token(6, "AST"));
            }
            this.labeledElementInit = "null";
            this.commonExtraArgs = "_t";
            this.commonExtraParams = "AST _t";
            this.commonLocalVars = "";
            this.lt1Value = new StringBuffer("(").append(this.labeledElementASTType).append(")_t").toString();
            this.exceptionThrown = "RecognitionException";
            this.throwNoViable = "throw new NoViableAltException(_t);";
            return;
        }
        this.antlrTool.panic("Unknown grammar type");
    }

    public JavaCodeGeneratorPrintWriterManager getPrintWriterManager() {
        if (this.printWriterManager == null) {
            this.printWriterManager = new DefaultJavaCodeGeneratorPrintWriterManager();
        }
        return this.printWriterManager;
    }

    public void setPrintWriterManager(JavaCodeGeneratorPrintWriterManager javaCodeGeneratorPrintWriterManager) {
        this.printWriterManager = javaCodeGeneratorPrintWriterManager;
    }

    @Override // antlr.CodeGenerator
    public void setTool(Tool tool) {
        super.setTool(tool);
    }
}
