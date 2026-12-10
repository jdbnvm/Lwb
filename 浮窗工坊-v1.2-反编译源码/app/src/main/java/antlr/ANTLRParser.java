package antlr;

import antlr.collections.impl.BitSet;

/* loaded from: classes2.dex */
public class ANTLRParser extends LLkParser implements ANTLRTokenTypes {
    private static final boolean DEBUG_PARSER = false;
    Tool antlrTool;
    ANTLRGrammarParseBehavior behavior;
    protected int blockNesting;
    public static final String[] _tokenNames = {"<0>", "EOF", "<2>", "NULL_TREE_LOOKAHEAD", "\"tokens\"", "\"header\"", "STRING_LITERAL", "ACTION", "DOC_COMMENT", "\"lexclass\"", "\"class\"", "\"extends\"", "\"Lexer\"", "\"TreeParser\"", "OPTIONS", "ASSIGN", "SEMI", "RCURLY", "\"charVocabulary\"", "CHAR_LITERAL", "INT", "OR", "RANGE", "TOKENS", "TOKEN_REF", "OPEN_ELEMENT_OPTION", "CLOSE_ELEMENT_OPTION", "LPAREN", "RPAREN", "\"Parser\"", "\"protected\"", "\"public\"", "\"private\"", "BANG", "ARG_ACTION", "\"returns\"", "COLON", "\"throws\"", "COMMA", "\"exception\"", "\"catch\"", "RULE_REF", "NOT_OP", "SEMPRED", "TREE_BEGIN", "QUESTION", "STAR", "PLUS", "IMPLIES", "CARET", "WILDCARD", "\"options\"", "WS", "COMMENT", "SL_COMMENT", "ML_COMMENT", "ESC", "DIGIT", "XDIGIT", "NESTED_ARG_ACTION", "NESTED_ACTION", "WS_LOOP", "INTERNAL_RULE_REF", "WS_OPT"};
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    public static final BitSet _tokenSet_2 = new BitSet(mk_tokenSet_2());
    public static final BitSet _tokenSet_3 = new BitSet(mk_tokenSet_3());
    public static final BitSet _tokenSet_4 = new BitSet(mk_tokenSet_4());
    public static final BitSet _tokenSet_5 = new BitSet(mk_tokenSet_5());
    public static final BitSet _tokenSet_6 = new BitSet(mk_tokenSet_6());
    public static final BitSet _tokenSet_7 = new BitSet(mk_tokenSet_7());
    public static final BitSet _tokenSet_8 = new BitSet(mk_tokenSet_8());
    public static final BitSet _tokenSet_9 = new BitSet(mk_tokenSet_9());
    public static final BitSet _tokenSet_10 = new BitSet(mk_tokenSet_10());
    public static final BitSet _tokenSet_11 = new BitSet(mk_tokenSet_11());

    public ANTLRParser(TokenBuffer tokenBuffer, ANTLRGrammarParseBehavior aNTLRGrammarParseBehavior, Tool tool) {
        super(tokenBuffer, 1);
        this.blockNesting = -1;
        this.tokenNames = _tokenNames;
        this.behavior = aNTLRGrammarParseBehavior;
        this.antlrTool = tool;
    }

    @Override // antlr.Parser
    public void reportError(String str) {
        this.antlrTool.error(str, getFilename(), -1, -1);
    }

    @Override // antlr.Parser
    public void reportError(RecognitionException recognitionException) {
        reportError(recognitionException, recognitionException.getErrorMessage());
    }

    public void reportError(RecognitionException recognitionException, String str) {
        this.antlrTool.error(str, recognitionException.getFilename(), recognitionException.getLine(), recognitionException.getColumn());
    }

    @Override // antlr.Parser
    public void reportWarning(String str) {
        this.antlrTool.warning(str, getFilename(), -1, -1);
    }

    private boolean lastInRule() throws TokenStreamException {
        if (this.blockNesting == 0) {
            return mo77LA(1) == 16 || mo77LA(1) == 39 || mo77LA(1) == 21;
        }
        return false;
    }

    private void checkForMissingEndRule(Token token) {
        if (token.getColumn() == 1) {
            this.antlrTool.warning("did you forget to terminate previous rule?", getFilename(), token.getLine(), token.getColumn());
        }
    }

    protected ANTLRParser(TokenBuffer tokenBuffer, int i) {
        super(tokenBuffer, i);
        this.blockNesting = -1;
        this.tokenNames = _tokenNames;
    }

    public ANTLRParser(TokenBuffer tokenBuffer) {
        this(tokenBuffer, 2);
    }

    protected ANTLRParser(TokenStream tokenStream, int i) {
        super(tokenStream, i);
        this.blockNesting = -1;
        this.tokenNames = _tokenNames;
    }

    public ANTLRParser(TokenStream tokenStream) {
        this(tokenStream, 2);
    }

    public ANTLRParser(ParserSharedInputState parserSharedInputState) {
        super(parserSharedInputState, 2);
        this.blockNesting = -1;
        this.tokenNames = _tokenNames;
    }

    public final void grammar() throws RecognitionException, TokenStreamException {
        Token token = null;
        while (mo77LA(1) == 5) {
            try {
                if (this.inputState.guessing == 0) {
                    token = null;
                }
                match(5);
                int LA = mo77LA(1);
                if (LA == 6) {
                    token = mo78LT(1);
                    match(6);
                } else if (LA != 7) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                Token LT = mo78LT(1);
                match(7);
                if (this.inputState.guessing == 0) {
                    this.behavior.refHeaderAction(token, LT);
                }
            } catch (RecognitionException e) {
                if (this.inputState.guessing == 0) {
                    reportError(e, new StringBuffer("rule grammar trapped:\n").append(e.toString()).toString());
                    consumeUntil(1);
                    return;
                }
                throw e;
            }
        }
        int LA2 = mo77LA(1);
        if (LA2 != 1) {
            if (LA2 == 14) {
                fileOptionsSpec();
            } else {
                switch (LA2) {
                    case 7:
                    case 8:
                    case 9:
                    case 10:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        }
        while (mo77LA(1) >= 7 && mo77LA(1) <= 10) {
            classDef();
        }
        match(1);
    }

    public final void fileOptionsSpec() throws RecognitionException, TokenStreamException {
        match(14);
        while (true) {
            if (mo77LA(1) == 24 || mo77LA(1) == 41) {
                Token m74id = m74id();
                match(15);
                Token optionValue = optionValue();
                if (this.inputState.guessing == 0) {
                    this.behavior.setFileOption(m74id, optionValue, getInputState().filename);
                }
                match(16);
            } else {
                match(17);
                return;
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x00a7 A[Catch: RecognitionException -> 0x0136, TryCatch #2 {RecognitionException -> 0x0136, blocks: (B:3:0x0008, B:4:0x000c, B:5:0x000f, B:6:0x012a, B:7:0x0135, B:9:0x0013, B:11:0x0021, B:12:0x0026, B:13:0x002a, B:14:0x002d, B:15:0x011e, B:16:0x0129, B:17:0x0031, B:19:0x003e, B:20:0x0044, B:22:0x0051, B:26:0x00a7, B:27:0x0100, B:29:0x0109, B:32:0x00ab, B:34:0x00b1, B:36:0x00b7, B:38:0x00bd, B:42:0x00d9, B:44:0x00e7, B:45:0x00eb, B:47:0x00f1, B:49:0x00f7, B:51:0x00fd, B:52:0x0110, B:53:0x011d, B:57:0x0057, B:59:0x005d, B:61:0x0065, B:68:0x009b), top: B:2:0x0008 }] */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0109 A[Catch: RecognitionException -> 0x0136, TryCatch #2 {RecognitionException -> 0x0136, blocks: (B:3:0x0008, B:4:0x000c, B:5:0x000f, B:6:0x012a, B:7:0x0135, B:9:0x0013, B:11:0x0021, B:12:0x0026, B:13:0x002a, B:14:0x002d, B:15:0x011e, B:16:0x0129, B:17:0x0031, B:19:0x003e, B:20:0x0044, B:22:0x0051, B:26:0x00a7, B:27:0x0100, B:29:0x0109, B:32:0x00ab, B:34:0x00b1, B:36:0x00b7, B:38:0x00bd, B:42:0x00d9, B:44:0x00e7, B:45:0x00eb, B:47:0x00f1, B:49:0x00f7, B:51:0x00fd, B:52:0x0110, B:53:0x011d, B:57:0x0057, B:59:0x005d, B:61:0x0065, B:68:0x009b), top: B:2:0x0008 }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0194 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00ab A[Catch: RecognitionException -> 0x0136, TryCatch #2 {RecognitionException -> 0x0136, blocks: (B:3:0x0008, B:4:0x000c, B:5:0x000f, B:6:0x012a, B:7:0x0135, B:9:0x0013, B:11:0x0021, B:12:0x0026, B:13:0x002a, B:14:0x002d, B:15:0x011e, B:16:0x0129, B:17:0x0031, B:19:0x003e, B:20:0x0044, B:22:0x0051, B:26:0x00a7, B:27:0x0100, B:29:0x0109, B:32:0x00ab, B:34:0x00b1, B:36:0x00b7, B:38:0x00bd, B:42:0x00d9, B:44:0x00e7, B:45:0x00eb, B:47:0x00f1, B:49:0x00f7, B:51:0x00fd, B:52:0x0110, B:53:0x011d, B:57:0x0057, B:59:0x005d, B:61:0x0065, B:68:0x009b), top: B:2:0x0008 }] */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0076  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0095 A[Catch: RecognitionException -> 0x009a, TRY_LEAVE, TryCatch #0 {RecognitionException -> 0x009a, blocks: (B:63:0x0070, B:66:0x0078, B:69:0x0087, B:70:0x0094, B:71:0x0095), top: B:62:0x0070 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void classDef() throws RecognitionException, TokenStreamException {
        String str;
        boolean z;
        int LA;
        boolean z2;
        try {
            switch (mo77LA(1)) {
                case 7:
                    Token LT = mo78LT(1);
                    match(7);
                    if (this.inputState.guessing == 0) {
                        this.behavior.refPreambleAction(LT);
                        break;
                    }
                    break;
                case 8:
                case 9:
                case 10:
                    break;
                default:
                    throw new NoViableAltException(mo78LT(1), getFilename());
            }
            switch (mo77LA(1)) {
                case 8:
                    Token LT2 = mo78LT(1);
                    match(8);
                    if (this.inputState.guessing == 0) {
                        str = LT2.getText();
                        if ((mo77LA(1) != 9 || mo77LA(1) == 10) && (mo77LA(2) == 24 || mo77LA(2) == 41)) {
                            int mark = mark();
                            this.inputState.guessing++;
                            try {
                                LA = mo77LA(1);
                                if (LA != 9) {
                                    match(9);
                                } else if (LA == 10) {
                                    match(10);
                                    m74id();
                                    match(11);
                                    match(12);
                                } else {
                                    throw new NoViableAltException(mo78LT(1), getFilename());
                                }
                                z = true;
                            } catch (RecognitionException unused) {
                                z = false;
                            }
                            rewind(mark);
                            this.inputState.guessing--;
                        } else {
                            z = false;
                        }
                        if (!z) {
                            lexerSpec(str);
                        } else {
                            if (mo77LA(1) == 10 && (mo77LA(2) == 24 || mo77LA(2) == 41)) {
                                int mark2 = mark();
                                this.inputState.guessing++;
                                try {
                                    match(10);
                                    m74id();
                                    match(11);
                                    match(13);
                                    z2 = true;
                                } catch (RecognitionException unused2) {
                                    z2 = false;
                                }
                                rewind(mark2);
                                this.inputState.guessing--;
                            } else {
                                z2 = false;
                            }
                            if (z2) {
                                treeParserSpec(str);
                            } else if (mo77LA(1) == 10 && (mo77LA(2) == 24 || mo77LA(2) == 41)) {
                                parserSpec(str);
                            } else {
                                throw new NoViableAltException(mo78LT(1), getFilename());
                            }
                        }
                        rules();
                        if (this.inputState.guessing != 0) {
                            this.behavior.endGrammar();
                            return;
                        }
                        return;
                    }
                    break;
                case 9:
                case 10:
                    str = null;
                    if (mo77LA(1) != 9) {
                        break;
                    }
                    int mark3 = mark();
                    this.inputState.guessing++;
                    LA = mo77LA(1);
                    if (LA != 9) {
                    }
                    z = true;
                    rewind(mark3);
                    this.inputState.guessing--;
                    if (!z) {
                    }
                    rules();
                    if (this.inputState.guessing != 0) {
                    }
                    break;
                default:
                    throw new NoViableAltException(mo78LT(1), getFilename());
            }
        } catch (RecognitionException e) {
            if (this.inputState.guessing == 0) {
                if (e instanceof NoViableAltException) {
                    if (((NoViableAltException) e).token.getType() == 8) {
                        reportError(e, "JAVADOC comments may only prefix rules and grammars");
                    } else {
                        reportError(e, new StringBuffer("rule classDef trapped:\n").append(e.toString()).toString());
                    }
                } else {
                    reportError(e, new StringBuffer("rule classDef trapped:\n").append(e.toString()).toString());
                }
                this.behavior.abortGrammar();
                boolean z3 = true;
                while (z3) {
                    consume();
                    int LA2 = mo77LA(1);
                    if (LA2 == 1 || LA2 == 9 || LA2 == 10) {
                        z3 = false;
                    }
                }
                return;
            }
            throw e;
        }
    }

    /* renamed from: id */
    public final Token m74id() throws RecognitionException, TokenStreamException {
        int LA = mo77LA(1);
        if (LA == 24) {
            Token LT = mo78LT(1);
            match(24);
            if (this.inputState.guessing == 0) {
                return LT;
            }
            return null;
        }
        if (LA == 41) {
            Token LT2 = mo78LT(1);
            match(41);
            if (this.inputState.guessing == 0) {
                return LT2;
            }
            return null;
        }
        throw new NoViableAltException(mo78LT(1), getFilename());
    }

    public final void lexerSpec(String str) throws RecognitionException, TokenStreamException {
        Token token;
        int LA = mo77LA(1);
        String str2 = null;
        if (LA == 9) {
            Token LT = mo78LT(1);
            match(9);
            Token m74id = m74id();
            if (this.inputState.guessing == 0) {
                this.antlrTool.warning("lexclass' is deprecated; use 'class X extends Lexer'", getFilename(), LT.getLine(), LT.getColumn());
            }
            token = m74id;
        } else if (LA == 10) {
            match(10);
            token = m74id();
            match(11);
            match(12);
            int LA2 = mo77LA(1);
            if (LA2 != 16) {
                if (LA2 == 27) {
                    str2 = superClass();
                } else {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        } else {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        if (this.inputState.guessing == 0) {
            this.behavior.startLexer(getFilename(), token, str2, str);
        }
        match(16);
        int LA3 = mo77LA(1);
        if (LA3 != 7 && LA3 != 8) {
            if (LA3 == 14) {
                lexerOptionsSpec();
            } else if (LA3 != 41 && LA3 != 23 && LA3 != 24) {
                switch (LA3) {
                    case 30:
                    case 31:
                    case 32:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        }
        if (this.inputState.guessing == 0) {
            this.behavior.endOptions();
        }
        int LA4 = mo77LA(1);
        if (LA4 != 7 && LA4 != 8) {
            if (LA4 == 23) {
                tokensSpec();
            } else if (LA4 != 24 && LA4 != 41) {
                switch (LA4) {
                    case 30:
                    case 31:
                    case 32:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        }
        int LA5 = mo77LA(1);
        if (LA5 == 7) {
            Token LT2 = mo78LT(1);
            match(7);
            if (this.inputState.guessing == 0) {
                this.behavior.refMemberAction(LT2);
                return;
            }
            return;
        }
        if (LA5 == 8 || LA5 == 24 || LA5 == 41) {
            return;
        }
        switch (LA5) {
            case 30:
            case 31:
            case 32:
                return;
            default:
                throw new NoViableAltException(mo78LT(1), getFilename());
        }
    }

    public final void treeParserSpec(String str) throws RecognitionException, TokenStreamException {
        String str2;
        match(10);
        Token m74id = m74id();
        match(11);
        match(13);
        int LA = mo77LA(1);
        if (LA == 16) {
            str2 = null;
        } else if (LA == 27) {
            str2 = superClass();
        } else {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        if (this.inputState.guessing == 0) {
            this.behavior.startTreeWalker(getFilename(), m74id, str2, str);
        }
        match(16);
        int LA2 = mo77LA(1);
        if (LA2 != 7 && LA2 != 8) {
            if (LA2 == 14) {
                treeParserOptionsSpec();
            } else if (LA2 != 41 && LA2 != 23 && LA2 != 24) {
                switch (LA2) {
                    case 30:
                    case 31:
                    case 32:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        }
        if (this.inputState.guessing == 0) {
            this.behavior.endOptions();
        }
        int LA3 = mo77LA(1);
        if (LA3 != 7 && LA3 != 8) {
            if (LA3 == 23) {
                tokensSpec();
            } else if (LA3 != 24 && LA3 != 41) {
                switch (LA3) {
                    case 30:
                    case 31:
                    case 32:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        }
        int LA4 = mo77LA(1);
        if (LA4 == 7) {
            Token LT = mo78LT(1);
            match(7);
            if (this.inputState.guessing == 0) {
                this.behavior.refMemberAction(LT);
                return;
            }
            return;
        }
        if (LA4 == 8 || LA4 == 24 || LA4 == 41) {
            return;
        }
        switch (LA4) {
            case 30:
            case 31:
            case 32:
                return;
            default:
                throw new NoViableAltException(mo78LT(1), getFilename());
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x006a  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x008b  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00a2  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00ab  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00ba  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x00cf  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00d8  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00ef  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void parserSpec(String str) throws RecognitionException, TokenStreamException {
        String superClass;
        int LA;
        int LA2;
        int LA3;
        match(10);
        Token m74id = m74id();
        int LA4 = mo77LA(1);
        if (LA4 == 11) {
            match(11);
            match(29);
            int LA5 = mo77LA(1);
            if (LA5 != 16) {
                if (LA5 == 27) {
                    superClass = superClass();
                    if (this.inputState.guessing == 0) {
                        this.behavior.startParser(getFilename(), m74id, superClass, str);
                    }
                    match(16);
                    LA = mo77LA(1);
                    if (LA != 7 && LA != 8) {
                        if (LA != 14) {
                            parserOptionsSpec();
                        } else if (LA != 41 && LA != 23 && LA != 24) {
                            switch (LA) {
                                case 30:
                                case 31:
                                case 32:
                                    break;
                                default:
                                    throw new NoViableAltException(mo78LT(1), getFilename());
                            }
                        }
                    }
                    if (this.inputState.guessing == 0) {
                        this.behavior.endOptions();
                    }
                    LA2 = mo77LA(1);
                    if (LA2 != 7 && LA2 != 8) {
                        if (LA2 != 23) {
                            tokensSpec();
                        } else if (LA2 != 24 && LA2 != 41) {
                            switch (LA2) {
                                case 30:
                                case 31:
                                case 32:
                                    break;
                                default:
                                    throw new NoViableAltException(mo78LT(1), getFilename());
                            }
                        }
                    }
                    LA3 = mo77LA(1);
                    if (LA3 != 7) {
                        Token LT = mo78LT(1);
                        match(7);
                        if (this.inputState.guessing == 0) {
                            this.behavior.refMemberAction(LT);
                            return;
                        }
                        return;
                    }
                    if (LA3 == 8 || LA3 == 24 || LA3 == 41) {
                        return;
                    }
                    switch (LA3) {
                        case 30:
                        case 31:
                        case 32:
                            return;
                        default:
                            throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                }
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
        } else if (LA4 == 16) {
            if (this.inputState.guessing == 0) {
                this.antlrTool.warning("use 'class X extends Parser'", getFilename(), m74id.getLine(), m74id.getColumn());
            }
        } else {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        superClass = null;
        if (this.inputState.guessing == 0) {
        }
        match(16);
        LA = mo77LA(1);
        if (LA != 7) {
            if (LA != 14) {
            }
        }
        if (this.inputState.guessing == 0) {
        }
        LA2 = mo77LA(1);
        if (LA2 != 7) {
            if (LA2 != 23) {
            }
        }
        LA3 = mo77LA(1);
        if (LA3 != 7) {
        }
    }

    public final void rules() throws RecognitionException, TokenStreamException {
        int i = 0;
        while (_tokenSet_0.member(mo77LA(1)) && _tokenSet_1.member(mo77LA(2))) {
            rule();
            i++;
        }
        if (i < 1) {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
    }

    public final Token optionValue() throws RecognitionException, TokenStreamException {
        int LA = mo77LA(1);
        if (LA == 6) {
            Token LT = mo78LT(1);
            match(6);
            if (this.inputState.guessing == 0) {
                return LT;
            }
            return null;
        }
        if (LA == 24 || LA == 41) {
            return qualifiedID();
        }
        if (LA == 19) {
            Token LT2 = mo78LT(1);
            match(19);
            if (this.inputState.guessing == 0) {
                return LT2;
            }
            return null;
        }
        if (LA == 20) {
            Token LT3 = mo78LT(1);
            match(20);
            if (this.inputState.guessing == 0) {
                return LT3;
            }
            return null;
        }
        throw new NoViableAltException(mo78LT(1), getFilename());
    }

    public final void parserOptionsSpec() throws RecognitionException, TokenStreamException {
        match(14);
        while (true) {
            if (mo77LA(1) == 24 || mo77LA(1) == 41) {
                Token m74id = m74id();
                match(15);
                Token optionValue = optionValue();
                if (this.inputState.guessing == 0) {
                    this.behavior.setGrammarOption(m74id, optionValue);
                }
                match(16);
            } else {
                match(17);
                return;
            }
        }
    }

    public final void treeParserOptionsSpec() throws RecognitionException, TokenStreamException {
        match(14);
        while (true) {
            if (mo77LA(1) == 24 || mo77LA(1) == 41) {
                Token m74id = m74id();
                match(15);
                Token optionValue = optionValue();
                if (this.inputState.guessing == 0) {
                    this.behavior.setGrammarOption(m74id, optionValue);
                }
                match(16);
            } else {
                match(17);
                return;
            }
        }
    }

    public final void lexerOptionsSpec() throws RecognitionException, TokenStreamException {
        match(14);
        while (true) {
            int LA = mo77LA(1);
            if (LA == 18) {
                match(18);
                match(15);
                BitSet charSet = charSet();
                match(16);
                if (this.inputState.guessing == 0) {
                    this.behavior.setCharVocabulary(charSet);
                }
            } else if (LA == 24 || LA == 41) {
                Token m74id = m74id();
                match(15);
                Token optionValue = optionValue();
                if (this.inputState.guessing == 0) {
                    this.behavior.setGrammarOption(m74id, optionValue);
                }
                match(16);
            } else {
                match(17);
                return;
            }
        }
    }

    public final BitSet charSet() throws RecognitionException, TokenStreamException {
        BitSet blockElement = setBlockElement();
        while (mo77LA(1) == 21) {
            match(21);
            BitSet blockElement2 = setBlockElement();
            if (this.inputState.guessing == 0) {
                blockElement.orInPlace(blockElement2);
            }
        }
        return blockElement;
    }

    public final void subruleOptionsSpec() throws RecognitionException, TokenStreamException {
        match(14);
        while (true) {
            if (mo77LA(1) == 24 || mo77LA(1) == 41) {
                Token m74id = m74id();
                match(15);
                Token optionValue = optionValue();
                if (this.inputState.guessing == 0) {
                    this.behavior.setSubruleOption(m74id, optionValue);
                }
                match(16);
            } else {
                match(17);
                return;
            }
        }
    }

    public final Token qualifiedID() throws RecognitionException, TokenStreamException {
        StringBuffer stringBuffer = new StringBuffer(30);
        Token m74id = m74id();
        if (this.inputState.guessing == 0) {
            stringBuffer.append(m74id.getText());
        }
        while (mo77LA(1) == 50) {
            match(50);
            m74id = m74id();
            if (this.inputState.guessing == 0) {
                stringBuffer.append('.');
                stringBuffer.append(m74id.getText());
            }
        }
        if (this.inputState.guessing != 0) {
            return null;
        }
        CommonToken commonToken = new CommonToken(24, stringBuffer.toString());
        commonToken.setLine(m74id.getLine());
        return commonToken;
    }

    public final BitSet setBlockElement() throws RecognitionException, TokenStreamException {
        BitSet bitSet;
        int i;
        Token LT = mo78LT(1);
        match(19);
        if (this.inputState.guessing == 0) {
            i = ANTLRLexer.tokenTypeForCharLiteral(LT.getText());
            bitSet = BitSet.m84of(i);
        } else {
            bitSet = null;
            i = 0;
        }
        int LA = mo77LA(1);
        if (LA != 16 && LA != 21) {
            if (LA == 22) {
                match(22);
                Token LT2 = mo78LT(1);
                match(19);
                if (this.inputState.guessing == 0) {
                    int i2 = ANTLRLexer.tokenTypeForCharLiteral(LT2.getText());
                    if (i2 < i) {
                        this.antlrTool.error("Malformed range line ", getFilename(), LT.getLine(), LT.getColumn());
                    }
                    for (int i3 = i + 1; i3 <= i2; i3++) {
                        bitSet.add(i3);
                    }
                }
            } else {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
        }
        return bitSet;
    }

    public final void tokensSpec() throws RecognitionException, TokenStreamException {
        match(23);
        int i = 0;
        Token token = null;
        while (true) {
            if (mo77LA(1) != 6 && mo77LA(1) != 24) {
                if (i < 1) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                match(17);
                return;
            }
            int LA = mo77LA(1);
            if (LA == 6) {
                Token LT = mo78LT(1);
                match(6);
                if (this.inputState.guessing == 0) {
                    this.behavior.defineToken(null, LT);
                }
                int LA2 = mo77LA(1);
                if (LA2 == 16) {
                    continue;
                } else if (LA2 == 25) {
                    tokensSpecOptions(LT);
                } else {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
            } else if (LA == 24) {
                if (this.inputState.guessing == 0) {
                    token = null;
                }
                Token LT2 = mo78LT(1);
                match(24);
                int LA3 = mo77LA(1);
                if (LA3 == 15) {
                    match(15);
                    token = mo78LT(1);
                    match(6);
                } else if (LA3 != 16 && LA3 != 25) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                if (this.inputState.guessing == 0) {
                    this.behavior.defineToken(LT2, token);
                }
                int LA4 = mo77LA(1);
                if (LA4 == 16) {
                    continue;
                } else if (LA4 == 25) {
                    tokensSpecOptions(LT2);
                } else {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
            } else {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
            match(16);
            i++;
        }
    }

    public final void tokensSpecOptions(Token token) throws RecognitionException, TokenStreamException {
        match(25);
        Token m74id = m74id();
        match(15);
        Token optionValue = optionValue();
        if (this.inputState.guessing == 0) {
            this.behavior.refTokensSpecElementOption(token, m74id, optionValue);
        }
        while (mo77LA(1) == 16) {
            match(16);
            Token m74id2 = m74id();
            match(15);
            Token optionValue2 = optionValue();
            if (this.inputState.guessing == 0) {
                this.behavior.refTokensSpecElementOption(token, m74id2, optionValue2);
            }
        }
        match(26);
    }

    public final String superClass() throws RecognitionException, TokenStreamException {
        match(27);
        String stripFrontBack = this.inputState.guessing == 0 ? StringUtils.stripFrontBack(mo78LT(1).getText(), "\"", "\"") : null;
        match(6);
        match(28);
        return stripFrontBack;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x003e A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:14:0x0043  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0051  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x009c A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00a1  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x00c3  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x00d0 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x00d5  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00e3  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00fb A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0100  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x010e  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x012d A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0135  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0139  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x014d  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x0168  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x019b A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01a1  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x01b7  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x01c0  */
    /* JADX WARN: Removed duplicated region for block: B:85:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:86:0x0178  */
    /* JADX WARN: Removed duplicated region for block: B:89:0x00bc A[FALL_THROUGH] */
    /* JADX WARN: Removed duplicated region for block: B:90:0x0065  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x0079  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void rule() throws RecognitionException, TokenStreamException {
        String text;
        int LA;
        String str;
        int LA2;
        boolean z;
        int LA3;
        int LA4;
        int LA5;
        int LA6;
        int LA7;
        int LA8;
        this.blockNesting = -1;
        int LA9 = mo77LA(1);
        if (LA9 == 8) {
            Token LT = mo78LT(1);
            match(8);
            if (this.inputState.guessing == 0) {
                text = LT.getText();
                LA = mo77LA(1);
                if (LA != 24) {
                    switch (LA) {
                    }
                }
                str = "public";
                Token m74id = m74id();
                LA2 = mo77LA(1);
                if (LA2 != 7) {
                }
                z = true;
                if (this.inputState.guessing == 0) {
                }
                LA3 = mo77LA(1);
                if (LA3 != 7) {
                }
                LA4 = mo77LA(1);
                if (LA4 != 7) {
                }
                LA5 = mo77LA(1);
                if (LA5 != 7) {
                }
                LA6 = mo77LA(1);
                if (LA6 != 7) {
                }
                LA7 = mo77LA(1);
                if (LA7 != 7) {
                }
                match(36);
                block();
                match(16);
                LA8 = mo77LA(1);
                if (LA8 != 1) {
                }
                if (this.inputState.guessing != 0) {
                }
            }
        } else if (LA9 != 24 && LA9 != 41) {
            switch (LA9) {
                case 30:
                case 31:
                case 32:
                    break;
                default:
                    throw new NoViableAltException(mo78LT(1), getFilename());
            }
            LA = mo77LA(1);
            if (LA != 24 && LA != 41) {
                switch (LA) {
                    case 30:
                        Token LT2 = mo78LT(1);
                        match(30);
                        if (this.inputState.guessing == 0) {
                            str = LT2.getText();
                            Token m74id2 = m74id();
                            LA2 = mo77LA(1);
                            if (LA2 != 7 && LA2 != 14) {
                                switch (LA2) {
                                    case 33:
                                        match(33);
                                        if (this.inputState.guessing == 0) {
                                            z = false;
                                            if (this.inputState.guessing == 0) {
                                                this.behavior.defineRuleName(m74id2, str, z, text);
                                            }
                                            LA3 = mo77LA(1);
                                            if (LA3 != 7 && LA3 != 14) {
                                                switch (LA3) {
                                                    case 34:
                                                        Token LT3 = mo78LT(1);
                                                        match(34);
                                                        if (this.inputState.guessing == 0) {
                                                            this.behavior.refArgAction(LT3);
                                                            break;
                                                        }
                                                        break;
                                                    case 35:
                                                    case 36:
                                                    case 37:
                                                        break;
                                                    default:
                                                        throw new NoViableAltException(mo78LT(1), getFilename());
                                                }
                                            }
                                            LA4 = mo77LA(1);
                                            if (LA4 != 7 && LA4 != 14) {
                                                switch (LA4) {
                                                    case 35:
                                                        match(35);
                                                        Token LT4 = mo78LT(1);
                                                        match(34);
                                                        if (this.inputState.guessing == 0) {
                                                            this.behavior.refReturnAction(LT4);
                                                            break;
                                                        }
                                                        break;
                                                    case 36:
                                                    case 37:
                                                        break;
                                                    default:
                                                        throw new NoViableAltException(mo78LT(1), getFilename());
                                                }
                                            }
                                            LA5 = mo77LA(1);
                                            if (LA5 != 7 && LA5 != 14 && LA5 != 36) {
                                                if (LA5 != 37) {
                                                    throwsSpec();
                                                } else {
                                                    throw new NoViableAltException(mo78LT(1), getFilename());
                                                }
                                            }
                                            LA6 = mo77LA(1);
                                            if (LA6 != 7) {
                                                if (LA6 == 14) {
                                                    ruleOptionsSpec();
                                                } else if (LA6 != 36) {
                                                    throw new NoViableAltException(mo78LT(1), getFilename());
                                                }
                                            }
                                            LA7 = mo77LA(1);
                                            if (LA7 != 7) {
                                                Token LT5 = mo78LT(1);
                                                match(7);
                                                if (this.inputState.guessing == 0) {
                                                    this.behavior.refInitAction(LT5);
                                                }
                                            } else if (LA7 != 36) {
                                                throw new NoViableAltException(mo78LT(1), getFilename());
                                            }
                                            match(36);
                                            block();
                                            match(16);
                                            LA8 = mo77LA(1);
                                            if (LA8 != 1 && LA8 != 24) {
                                                if (LA8 != 39) {
                                                    exceptionGroup();
                                                } else if (LA8 != 41) {
                                                    switch (LA8) {
                                                        case 7:
                                                        case 8:
                                                        case 9:
                                                        case 10:
                                                            break;
                                                        default:
                                                            switch (LA8) {
                                                                case 30:
                                                                case 31:
                                                                case 32:
                                                                    break;
                                                                default:
                                                                    throw new NoViableAltException(mo78LT(1), getFilename());
                                                            }
                                                    }
                                                }
                                            }
                                            if (this.inputState.guessing != 0) {
                                                this.behavior.endRule(m74id2.getText());
                                                return;
                                            }
                                            return;
                                        }
                                    case 34:
                                    case 35:
                                    case 36:
                                    case 37:
                                        z = true;
                                        if (this.inputState.guessing == 0) {
                                        }
                                        LA3 = mo77LA(1);
                                        if (LA3 != 7) {
                                            switch (LA3) {
                                            }
                                        }
                                        LA4 = mo77LA(1);
                                        if (LA4 != 7) {
                                            switch (LA4) {
                                            }
                                        }
                                        LA5 = mo77LA(1);
                                        if (LA5 != 7) {
                                            if (LA5 != 37) {
                                            }
                                        }
                                        LA6 = mo77LA(1);
                                        if (LA6 != 7) {
                                        }
                                        LA7 = mo77LA(1);
                                        if (LA7 != 7) {
                                        }
                                        match(36);
                                        block();
                                        match(16);
                                        LA8 = mo77LA(1);
                                        if (LA8 != 1) {
                                            if (LA8 != 39) {
                                            }
                                        }
                                        if (this.inputState.guessing != 0) {
                                        }
                                        break;
                                    default:
                                        throw new NoViableAltException(mo78LT(1), getFilename());
                                }
                            }
                            z = true;
                            if (this.inputState.guessing == 0) {
                            }
                            LA3 = mo77LA(1);
                            if (LA3 != 7) {
                            }
                            LA4 = mo77LA(1);
                            if (LA4 != 7) {
                            }
                            LA5 = mo77LA(1);
                            if (LA5 != 7) {
                            }
                            LA6 = mo77LA(1);
                            if (LA6 != 7) {
                            }
                            LA7 = mo77LA(1);
                            if (LA7 != 7) {
                            }
                            match(36);
                            block();
                            match(16);
                            LA8 = mo77LA(1);
                            if (LA8 != 1) {
                            }
                            if (this.inputState.guessing != 0) {
                            }
                        }
                        break;
                    case 31:
                        Token LT6 = mo78LT(1);
                        match(31);
                        if (this.inputState.guessing == 0) {
                            str = LT6.getText();
                            Token m74id22 = m74id();
                            LA2 = mo77LA(1);
                            if (LA2 != 7) {
                                switch (LA2) {
                                }
                            }
                            z = true;
                            if (this.inputState.guessing == 0) {
                            }
                            LA3 = mo77LA(1);
                            if (LA3 != 7) {
                            }
                            LA4 = mo77LA(1);
                            if (LA4 != 7) {
                            }
                            LA5 = mo77LA(1);
                            if (LA5 != 7) {
                            }
                            LA6 = mo77LA(1);
                            if (LA6 != 7) {
                            }
                            LA7 = mo77LA(1);
                            if (LA7 != 7) {
                            }
                            match(36);
                            block();
                            match(16);
                            LA8 = mo77LA(1);
                            if (LA8 != 1) {
                            }
                            if (this.inputState.guessing != 0) {
                            }
                        }
                        break;
                    case 32:
                        Token LT7 = mo78LT(1);
                        match(32);
                        if (this.inputState.guessing == 0) {
                            str = LT7.getText();
                            Token m74id222 = m74id();
                            LA2 = mo77LA(1);
                            if (LA2 != 7) {
                            }
                            z = true;
                            if (this.inputState.guessing == 0) {
                            }
                            LA3 = mo77LA(1);
                            if (LA3 != 7) {
                            }
                            LA4 = mo77LA(1);
                            if (LA4 != 7) {
                            }
                            LA5 = mo77LA(1);
                            if (LA5 != 7) {
                            }
                            LA6 = mo77LA(1);
                            if (LA6 != 7) {
                            }
                            LA7 = mo77LA(1);
                            if (LA7 != 7) {
                            }
                            match(36);
                            block();
                            match(16);
                            LA8 = mo77LA(1);
                            if (LA8 != 1) {
                            }
                            if (this.inputState.guessing != 0) {
                            }
                        }
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
            str = "public";
            Token m74id2222 = m74id();
            LA2 = mo77LA(1);
            if (LA2 != 7) {
            }
            z = true;
            if (this.inputState.guessing == 0) {
            }
            LA3 = mo77LA(1);
            if (LA3 != 7) {
            }
            LA4 = mo77LA(1);
            if (LA4 != 7) {
            }
            LA5 = mo77LA(1);
            if (LA5 != 7) {
            }
            LA6 = mo77LA(1);
            if (LA6 != 7) {
            }
            LA7 = mo77LA(1);
            if (LA7 != 7) {
            }
            match(36);
            block();
            match(16);
            LA8 = mo77LA(1);
            if (LA8 != 1) {
            }
            if (this.inputState.guessing != 0) {
            }
        }
        text = null;
        LA = mo77LA(1);
        if (LA != 24) {
        }
        str = "public";
        Token m74id22222 = m74id();
        LA2 = mo77LA(1);
        if (LA2 != 7) {
        }
        z = true;
        if (this.inputState.guessing == 0) {
        }
        LA3 = mo77LA(1);
        if (LA3 != 7) {
        }
        LA4 = mo77LA(1);
        if (LA4 != 7) {
        }
        LA5 = mo77LA(1);
        if (LA5 != 7) {
        }
        LA6 = mo77LA(1);
        if (LA6 != 7) {
        }
        LA7 = mo77LA(1);
        if (LA7 != 7) {
        }
        match(36);
        block();
        match(16);
        LA8 = mo77LA(1);
        if (LA8 != 1) {
        }
        if (this.inputState.guessing != 0) {
        }
    }

    public final void throwsSpec() throws RecognitionException, TokenStreamException {
        match(37);
        String text = this.inputState.guessing == 0 ? m74id().getText() : null;
        while (mo77LA(1) == 38) {
            match(38);
            Token m74id = m74id();
            if (this.inputState.guessing == 0) {
                text = new StringBuffer().append(text).append(",").append(m74id.getText()).toString();
            }
        }
        if (this.inputState.guessing == 0) {
            this.behavior.setUserExceptions(text);
        }
    }

    public final void ruleOptionsSpec() throws RecognitionException, TokenStreamException {
        match(14);
        while (true) {
            if (mo77LA(1) == 24 || mo77LA(1) == 41) {
                Token m74id = m74id();
                match(15);
                Token optionValue = optionValue();
                if (this.inputState.guessing == 0) {
                    this.behavior.setRuleOption(m74id, optionValue);
                }
                match(16);
            } else {
                match(17);
                return;
            }
        }
    }

    public final void block() throws RecognitionException, TokenStreamException {
        if (this.inputState.guessing == 0) {
            this.blockNesting++;
        }
        alternative();
        while (mo77LA(1) == 21) {
            match(21);
            alternative();
        }
        if (this.inputState.guessing == 0) {
            this.blockNesting--;
        }
    }

    public final void exceptionGroup() throws RecognitionException, TokenStreamException {
        if (this.inputState.guessing == 0) {
            this.behavior.beginExceptionGroup();
        }
        int i = 0;
        while (mo77LA(1) == 39) {
            exceptionSpec();
            i++;
        }
        if (i < 1) {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        if (this.inputState.guessing == 0) {
            this.behavior.endExceptionGroup();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:28:0x0052  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0063 A[LOOP:0: B:30:0x0057->B:32:0x0063, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x006d A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:39:0x0073  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0077  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x008b  */
    /* JADX WARN: Removed duplicated region for block: B:46:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void alternative() throws RecognitionException, TokenStreamException {
        boolean z;
        int LA;
        int LA2 = mo77LA(1);
        if (LA2 != 6 && LA2 != 7 && LA2 != 16 && LA2 != 19 && LA2 != 21 && LA2 != 24) {
            if (LA2 == 33) {
                match(33);
                if (this.inputState.guessing == 0) {
                    z = false;
                    if (this.inputState.guessing == 0) {
                    }
                    while (_tokenSet_2.member(mo77LA(1))) {
                    }
                    LA = mo77LA(1);
                    if (LA != 16) {
                        if (LA != 39) {
                        }
                    }
                    if (this.inputState.guessing == 0) {
                    }
                }
            } else if (LA2 != 39 && LA2 != 50 && LA2 != 27 && LA2 != 28) {
                switch (LA2) {
                    case 41:
                    case 42:
                    case 43:
                    case 44:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
                if (this.inputState.guessing == 0) {
                    this.behavior.beginAlt(z);
                }
                while (_tokenSet_2.member(mo77LA(1))) {
                    element();
                }
                LA = mo77LA(1);
                if (LA != 16 && LA != 21 && LA != 28) {
                    if (LA != 39) {
                        exceptionSpecNoLabel();
                    } else {
                        throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                }
                if (this.inputState.guessing == 0) {
                    this.behavior.endAlt();
                    return;
                }
                return;
            }
        }
        z = true;
        if (this.inputState.guessing == 0) {
        }
        while (_tokenSet_2.member(mo77LA(1))) {
        }
        LA = mo77LA(1);
        if (LA != 16) {
        }
        if (this.inputState.guessing == 0) {
        }
    }

    public final void element() throws RecognitionException, TokenStreamException {
        elementNoOptionSpec();
        int LA = mo77LA(1);
        if (LA == 6 || LA == 7 || LA == 16 || LA == 19 || LA == 21 || LA == 39 || LA == 50 || LA == 24) {
            return;
        }
        if (LA == 25) {
            elementOptionSpec();
        } else {
            if (LA == 27 || LA == 28) {
                return;
            }
            switch (LA) {
                case 41:
                case 42:
                case 43:
                case 44:
                    return;
                default:
                    throw new NoViableAltException(mo78LT(1), getFilename());
            }
        }
    }

    public final void exceptionSpecNoLabel() throws RecognitionException, TokenStreamException {
        match(39);
        if (this.inputState.guessing == 0) {
            this.behavior.beginExceptionSpec(null);
        }
        while (mo77LA(1) == 40) {
            exceptionHandler();
        }
        if (this.inputState.guessing == 0) {
            this.behavior.endExceptionSpec();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x0036, code lost:
    
        if (r3.inputState.guessing != 0) goto L15;
     */
    /* JADX WARN: Removed duplicated region for block: B:17:0x003f  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x004c A[LOOP:0: B:19:0x0044->B:21:0x004c, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0056  */
    /* JADX WARN: Removed duplicated region for block: B:27:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0038 A[FALL_THROUGH] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void exceptionSpec() throws RecognitionException, TokenStreamException {
        Token token;
        match(39);
        int LA = mo77LA(1);
        if (LA != 1 && LA != 24) {
            if (LA == 34) {
                token = mo78LT(1);
                match(34);
            } else {
                switch (LA) {
                    default:
                        switch (LA) {
                            default:
                                switch (LA) {
                                    case 39:
                                    case 40:
                                    case 41:
                                        break;
                                    default:
                                        throw new NoViableAltException(mo78LT(1), getFilename());
                                }
                                if (this.inputState.guessing == 0) {
                                    this.behavior.beginExceptionSpec(token);
                                }
                                while (mo77LA(1) == 40) {
                                    exceptionHandler();
                                }
                                if (this.inputState.guessing == 0) {
                                    this.behavior.endExceptionSpec();
                                    return;
                                }
                                return;
                            case 30:
                            case 31:
                            case 32:
                                token = null;
                                if (this.inputState.guessing == 0) {
                                }
                                while (mo77LA(1) == 40) {
                                }
                                if (this.inputState.guessing == 0) {
                                }
                                break;
                        }
                    case 7:
                    case 8:
                    case 9:
                    case 10:
                        break;
                }
            }
        }
        token = null;
        if (this.inputState.guessing == 0) {
        }
        while (mo77LA(1) == 40) {
        }
        if (this.inputState.guessing == 0) {
        }
    }

    public final void exceptionHandler() throws RecognitionException, TokenStreamException {
        match(40);
        Token LT = mo78LT(1);
        match(34);
        Token LT2 = mo78LT(1);
        match(7);
        if (this.inputState.guessing == 0) {
            this.behavior.refExceptionHandler(LT, LT2);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:104:0x0302  */
    /* JADX WARN: Removed duplicated region for block: B:109:0x0317  */
    /* JADX WARN: Removed duplicated region for block: B:111:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:169:0x00e2 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:175:0x00ee  */
    /* JADX WARN: Removed duplicated region for block: B:186:0x010f  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x0123  */
    /* JADX WARN: Removed duplicated region for block: B:193:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:222:0x018f  */
    /* JADX WARN: Removed duplicated region for block: B:224:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:86:0x02d3 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:92:0x02df  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void elementNoOptionSpec() throws RecognitionException, TokenStreamException {
        Token token;
        Token token2;
        Token token3;
        int LA;
        int i;
        Token m74id;
        Token token4;
        int LA2;
        int i2;
        int LA3 = mo77LA(1);
        if (LA3 == 7) {
            Token LT = mo78LT(1);
            match(7);
            if (this.inputState.guessing == 0) {
                this.behavior.refAction(LT);
                return;
            }
            return;
        }
        if (LA3 == 43) {
            Token LT2 = mo78LT(1);
            match(43);
            if (this.inputState.guessing == 0) {
                this.behavior.refSemPred(LT2);
                return;
            }
            return;
        }
        if (LA3 == 44) {
            tree();
            return;
        }
        if ((mo77LA(1) == 24 || mo77LA(1) == 41) && mo77LA(2) == 15) {
            Token m74id2 = m74id();
            match(15);
            if ((mo77LA(1) == 24 || mo77LA(1) == 41) && mo77LA(2) == 36) {
                Token m74id3 = m74id();
                match(36);
                if (this.inputState.guessing == 0) {
                    checkForMissingEndRule(m74id3);
                }
                token = m74id3;
            } else {
                if ((mo77LA(1) != 24 && mo77LA(1) != 41) || !_tokenSet_3.member(mo77LA(2))) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                token = null;
            }
            int LA4 = mo77LA(1);
            if (LA4 == 24) {
                Token LT3 = mo78LT(1);
                match(24);
                int LA5 = mo77LA(1);
                if (LA5 != 6 && LA5 != 7 && LA5 != 16 && LA5 != 19 && LA5 != 21) {
                    if (LA5 == 34) {
                        Token LT4 = mo78LT(1);
                        match(34);
                        if (this.inputState.guessing == 0) {
                            token2 = LT4;
                            if (this.inputState.guessing == 0) {
                            }
                        }
                    } else if (LA5 != 39 && LA5 != 50 && LA5 != 24 && LA5 != 25 && LA5 != 27 && LA5 != 28) {
                        switch (LA5) {
                            case 41:
                            case 42:
                            case 43:
                            case 44:
                                break;
                            default:
                                throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                        if (this.inputState.guessing == 0) {
                            this.behavior.refToken(m74id2, LT3, token, token2, false, 1, lastInRule());
                            return;
                        }
                        return;
                    }
                }
                token2 = null;
                if (this.inputState.guessing == 0) {
                }
            } else if (LA4 == 41) {
                Token LT5 = mo78LT(1);
                match(41);
                int LA6 = mo77LA(1);
                if (LA6 != 6 && LA6 != 7 && LA6 != 16 && LA6 != 19 && LA6 != 21 && LA6 != 39 && LA6 != 50 && LA6 != 24 && LA6 != 25 && LA6 != 27 && LA6 != 28 && LA6 != 33) {
                    if (LA6 == 34) {
                        Token LT6 = mo78LT(1);
                        match(34);
                        if (this.inputState.guessing == 0) {
                            token3 = LT6;
                            LA = mo77LA(1);
                            if (LA != 6) {
                                if (LA != 33) {
                                }
                            }
                            i = 1;
                            if (this.inputState.guessing == 0) {
                            }
                        }
                    } else {
                        switch (LA6) {
                            case 41:
                            case 42:
                            case 43:
                            case 44:
                                break;
                            default:
                                throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                        LA = mo77LA(1);
                        if (LA != 6 && LA != 7 && LA != 16 && LA != 19 && LA != 21) {
                            if (LA != 33) {
                                match(33);
                                if (this.inputState.guessing == 0) {
                                    i = 3;
                                    if (this.inputState.guessing == 0) {
                                    }
                                }
                            } else if (LA != 39 && LA != 50 && LA != 24 && LA != 25 && LA != 27 && LA != 28) {
                                switch (LA) {
                                    case 41:
                                    case 42:
                                    case 43:
                                    case 44:
                                        break;
                                    default:
                                        throw new NoViableAltException(mo78LT(1), getFilename());
                                }
                                if (this.inputState.guessing == 0) {
                                    this.behavior.refRule(m74id2, LT5, token, token3, i);
                                    return;
                                }
                                return;
                            }
                        }
                        i = 1;
                        if (this.inputState.guessing == 0) {
                        }
                    }
                }
                token3 = null;
                LA = mo77LA(1);
                if (LA != 6) {
                }
                i = 1;
                if (this.inputState.guessing == 0) {
                }
            } else {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
        } else {
            BitSet bitSet = _tokenSet_4;
            if (bitSet.member(mo77LA(1)) && _tokenSet_5.member(mo77LA(2))) {
                if ((mo77LA(1) == 24 || mo77LA(1) == 41) && mo77LA(2) == 36) {
                    m74id = m74id();
                    match(36);
                    if (this.inputState.guessing == 0) {
                        checkForMissingEndRule(m74id);
                    }
                } else {
                    if (!bitSet.member(mo77LA(1)) || !_tokenSet_6.member(mo77LA(2))) {
                        throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                    m74id = null;
                }
                int LA7 = mo77LA(1);
                if (LA7 == 27) {
                    ebnf(m74id, false);
                    return;
                }
                if (LA7 != 41) {
                    if (LA7 == 42) {
                        match(42);
                        int LA8 = mo77LA(1);
                        if (LA8 == 19 || LA8 == 24) {
                            notTerminal(m74id);
                            return;
                        } else {
                            if (LA8 == 27) {
                                ebnf(m74id, true);
                                return;
                            }
                            throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                    }
                    if ((mo77LA(1) == 6 || mo77LA(1) == 19 || mo77LA(1) == 24) && mo77LA(2) == 22) {
                        range(m74id);
                        return;
                    } else {
                        if (_tokenSet_7.member(mo77LA(1)) && _tokenSet_8.member(mo77LA(2))) {
                            terminal(m74id);
                            return;
                        }
                        throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                }
                Token LT7 = mo78LT(1);
                match(41);
                int LA9 = mo77LA(1);
                if (LA9 != 6 && LA9 != 7 && LA9 != 16 && LA9 != 19 && LA9 != 21 && LA9 != 39 && LA9 != 50 && LA9 != 24 && LA9 != 25 && LA9 != 27 && LA9 != 28 && LA9 != 33) {
                    if (LA9 == 34) {
                        Token LT8 = mo78LT(1);
                        match(34);
                        if (this.inputState.guessing == 0) {
                            token4 = LT8;
                            LA2 = mo77LA(1);
                            if (LA2 != 6) {
                                if (LA2 != 33) {
                                }
                            }
                            i2 = 1;
                            if (this.inputState.guessing == 0) {
                            }
                        }
                    } else {
                        switch (LA9) {
                            case 41:
                            case 42:
                            case 43:
                            case 44:
                                break;
                            default:
                                throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                        LA2 = mo77LA(1);
                        if (LA2 != 6 && LA2 != 7 && LA2 != 16 && LA2 != 19 && LA2 != 21) {
                            if (LA2 != 33) {
                                match(33);
                                if (this.inputState.guessing == 0) {
                                    i2 = 3;
                                    if (this.inputState.guessing == 0) {
                                    }
                                }
                            } else if (LA2 != 39 && LA2 != 50 && LA2 != 24 && LA2 != 25 && LA2 != 27 && LA2 != 28) {
                                switch (LA2) {
                                    case 41:
                                    case 42:
                                    case 43:
                                    case 44:
                                        break;
                                    default:
                                        throw new NoViableAltException(mo78LT(1), getFilename());
                                }
                                if (this.inputState.guessing == 0) {
                                    this.behavior.refRule(null, LT7, m74id, token4, i2);
                                    return;
                                }
                                return;
                            }
                        }
                        i2 = 1;
                        if (this.inputState.guessing == 0) {
                        }
                    }
                }
                token4 = null;
                LA2 = mo77LA(1);
                if (LA2 != 6) {
                }
                i2 = 1;
                if (this.inputState.guessing == 0) {
                }
            } else {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
        }
    }

    public final void elementOptionSpec() throws RecognitionException, TokenStreamException {
        match(25);
        Token m74id = m74id();
        match(15);
        Token optionValue = optionValue();
        if (this.inputState.guessing == 0) {
            this.behavior.refElementOption(m74id, optionValue);
        }
        while (mo77LA(1) == 16) {
            match(16);
            Token m74id2 = m74id();
            match(15);
            Token optionValue2 = optionValue();
            if (this.inputState.guessing == 0) {
                this.behavior.refElementOption(m74id2, optionValue2);
            }
        }
        match(26);
    }

    /* JADX WARN: Code restructure failed: missing block: B:46:0x00a4, code lost:
    
        if (r13.inputState.guessing == 0) goto L51;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x00c4, code lost:
    
        r8 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x00db, code lost:
    
        if (r13.inputState.guessing == 0) goto L63;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x00fb, code lost:
    
        r9 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x00f9, code lost:
    
        r9 = r14;
     */
    /* JADX WARN: Code restructure failed: missing block: B:63:0x00f7, code lost:
    
        if (r13.inputState.guessing == 0) goto L63;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x00c2, code lost:
    
        r8 = r14;
     */
    /* JADX WARN: Code restructure failed: missing block: B:68:0x00c0, code lost:
    
        if (r13.inputState.guessing == 0) goto L51;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void range(Token token) throws RecognitionException, TokenStreamException {
        Token LT;
        Token token2;
        Token LT2;
        Token token3;
        int i = 1;
        int LA = mo77LA(1);
        if (LA != 6) {
            if (LA == 19) {
                Token LT3 = mo78LT(1);
                match(19);
                match(22);
                Token LT4 = mo78LT(1);
                match(19);
                int LA2 = mo77LA(1);
                if (LA2 != 6 && LA2 != 7 && LA2 != 16 && LA2 != 19 && LA2 != 21) {
                    if (LA2 == 33) {
                        match(33);
                        if (this.inputState.guessing == 0) {
                            i = 3;
                        }
                    } else if (LA2 != 39 && LA2 != 50 && LA2 != 24 && LA2 != 25 && LA2 != 27 && LA2 != 28) {
                        switch (LA2) {
                            case 41:
                            case 42:
                            case 43:
                            case 44:
                                break;
                            default:
                                throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                    }
                }
                int i2 = i;
                if (this.inputState.guessing == 0) {
                    this.behavior.refCharRange(LT3, LT4, token, i2, lastInRule());
                    return;
                }
                return;
            }
            if (LA != 24) {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
        }
        int LA3 = mo77LA(1);
        if (LA3 == 6) {
            LT = mo78LT(1);
            match(6);
        } else if (LA3 == 24) {
            LT = mo78LT(1);
            match(24);
        } else {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        match(22);
        int LA4 = mo77LA(1);
        if (LA4 == 6) {
            LT2 = mo78LT(1);
            match(6);
        } else if (LA4 == 24) {
            LT2 = mo78LT(1);
            match(24);
        } else {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        int ast_type_spec = ast_type_spec();
        if (this.inputState.guessing == 0) {
            this.behavior.refTokenRange(token2, token3, token, ast_type_spec, lastInRule());
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x008f, code lost:
    
        if (r16.inputState.guessing != 0) goto L33;
     */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0099  */
    /* JADX WARN: Removed duplicated region for block: B:38:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void terminal(Token token) throws RecognitionException, TokenStreamException {
        Token token2;
        int i = 1;
        int LA = mo77LA(1);
        if (LA == 6) {
            Token LT = mo78LT(1);
            match(6);
            int ast_type_spec = ast_type_spec();
            if (this.inputState.guessing == 0) {
                this.behavior.refStringLiteral(LT, token, ast_type_spec, lastInRule());
                return;
            }
            return;
        }
        if (LA == 19) {
            Token LT2 = mo78LT(1);
            match(19);
            int LA2 = mo77LA(1);
            if (LA2 != 6 && LA2 != 7 && LA2 != 16 && LA2 != 19 && LA2 != 21) {
                if (LA2 == 33) {
                    match(33);
                    if (this.inputState.guessing == 0) {
                        i = 3;
                    }
                } else if (LA2 != 39 && LA2 != 50 && LA2 != 24 && LA2 != 25 && LA2 != 27 && LA2 != 28) {
                    switch (LA2) {
                        case 41:
                        case 42:
                        case 43:
                        case 44:
                            break;
                        default:
                            throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                }
            }
            int i2 = i;
            if (this.inputState.guessing == 0) {
                this.behavior.refCharLiteral(LT2, token, false, i2, lastInRule());
                return;
            }
            return;
        }
        if (LA != 24) {
            if (LA == 50) {
                Token LT3 = mo78LT(1);
                match(50);
                int ast_type_spec2 = ast_type_spec();
                if (this.inputState.guessing == 0) {
                    this.behavior.refWildcard(LT3, token, ast_type_spec2);
                    return;
                }
                return;
            }
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        Token LT4 = mo78LT(1);
        match(24);
        int ast_type_spec3 = ast_type_spec();
        int LA3 = mo77LA(1);
        if (LA3 != 6 && LA3 != 7 && LA3 != 16 && LA3 != 19 && LA3 != 21) {
            if (LA3 == 34) {
                token2 = mo78LT(1);
                match(34);
            } else if (LA3 != 39 && LA3 != 50 && LA3 != 24 && LA3 != 25 && LA3 != 27 && LA3 != 28) {
                switch (LA3) {
                    case 41:
                    case 42:
                    case 43:
                    case 44:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
                Token token3 = token2;
                if (this.inputState.guessing != 0) {
                    this.behavior.refToken(null, LT4, token, token3, false, ast_type_spec3, lastInRule());
                    return;
                }
                return;
            }
        }
        token2 = null;
        Token token32 = token2;
        if (this.inputState.guessing != 0) {
        }
    }

    public final void notTerminal(Token token) throws RecognitionException, TokenStreamException {
        int i = 1;
        int LA = mo77LA(1);
        if (LA != 19) {
            if (LA == 24) {
                Token LT = mo78LT(1);
                match(24);
                int ast_type_spec = ast_type_spec();
                if (this.inputState.guessing == 0) {
                    this.behavior.refToken(null, LT, token, null, true, ast_type_spec, lastInRule());
                    return;
                }
                return;
            }
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        Token LT2 = mo78LT(1);
        match(19);
        int LA2 = mo77LA(1);
        if (LA2 != 6 && LA2 != 7 && LA2 != 16 && LA2 != 19 && LA2 != 21) {
            if (LA2 == 33) {
                match(33);
                if (this.inputState.guessing == 0) {
                    i = 3;
                }
            } else if (LA2 != 39 && LA2 != 50 && LA2 != 24 && LA2 != 25 && LA2 != 27 && LA2 != 28) {
                switch (LA2) {
                    case 41:
                    case 42:
                    case 43:
                    case 44:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        }
        int i2 = i;
        if (this.inputState.guessing == 0) {
            this.behavior.refCharLiteral(LT2, token, true, i2, lastInRule());
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0182  */
    /* JADX WARN: Removed duplicated region for block: B:36:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void ebnf(Token token, boolean z) throws RecognitionException, TokenStreamException {
        Token LT = mo78LT(1);
        match(27);
        if (this.inputState.guessing == 0) {
            this.behavior.beginSubRule(token, LT, z);
        }
        if (mo77LA(1) == 14) {
            subruleOptionsSpec();
            int LA = mo77LA(1);
            if (LA == 7) {
                Token LT2 = mo78LT(1);
                match(7);
                if (this.inputState.guessing == 0) {
                    this.behavior.refInitAction(LT2);
                }
            } else if (LA != 36) {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
            match(36);
        } else if (mo77LA(1) == 7 && mo77LA(2) == 36) {
            Token LT3 = mo78LT(1);
            match(7);
            if (this.inputState.guessing == 0) {
                this.behavior.refInitAction(LT3);
            }
            match(36);
        } else if (!_tokenSet_9.member(mo77LA(1)) || !_tokenSet_10.member(mo77LA(2))) {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        block();
        match(28);
        int LA2 = mo77LA(1);
        if (LA2 != 6 && LA2 != 7 && LA2 != 16 && LA2 != 19 && LA2 != 21 && LA2 != 33 && LA2 != 39 && LA2 != 50 && LA2 != 24 && LA2 != 25 && LA2 != 27 && LA2 != 28) {
            switch (LA2) {
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                    break;
                case 48:
                    match(48);
                    if (this.inputState.guessing == 0) {
                        this.behavior.synPred();
                        break;
                    }
                    break;
                default:
                    throw new NoViableAltException(mo78LT(1), getFilename());
            }
            if (this.inputState.guessing != 0) {
                this.behavior.endSubRule();
                return;
            }
            return;
        }
        int LA3 = mo77LA(1);
        if (LA3 != 6 && LA3 != 7 && LA3 != 16 && LA3 != 19 && LA3 != 21 && LA3 != 33 && LA3 != 39 && LA3 != 50 && LA3 != 24 && LA3 != 25 && LA3 != 27 && LA3 != 28) {
            switch (LA3) {
                case 41:
                case 42:
                case 43:
                case 44:
                    break;
                case 45:
                    match(45);
                    if (this.inputState.guessing == 0) {
                        this.behavior.optionalSubRule();
                        break;
                    }
                    break;
                case 46:
                    match(46);
                    if (this.inputState.guessing == 0) {
                        this.behavior.zeroOrMoreSubRule();
                        break;
                    }
                    break;
                case 47:
                    match(47);
                    if (this.inputState.guessing == 0) {
                        this.behavior.oneOrMoreSubRule();
                        break;
                    }
                    break;
                default:
                    throw new NoViableAltException(mo78LT(1), getFilename());
            }
        }
        int LA4 = mo77LA(1);
        if (LA4 != 6 && LA4 != 7 && LA4 != 16 && LA4 != 19 && LA4 != 21) {
            if (LA4 == 33) {
                match(33);
                if (this.inputState.guessing == 0) {
                    this.behavior.noASTSubRule();
                }
            } else if (LA4 != 39 && LA4 != 50 && LA4 != 24 && LA4 != 25 && LA4 != 27 && LA4 != 28) {
                switch (LA4) {
                    case 41:
                    case 42:
                    case 43:
                    case 44:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
        }
        if (this.inputState.guessing != 0) {
        }
    }

    public final void tree() throws RecognitionException, TokenStreamException {
        Token LT = mo78LT(1);
        match(44);
        if (this.inputState.guessing == 0) {
            this.behavior.beginTree(LT);
        }
        rootNode();
        if (this.inputState.guessing == 0) {
            this.behavior.beginChildList();
        }
        int i = 0;
        while (_tokenSet_2.member(mo77LA(1))) {
            element();
            i++;
        }
        if (i < 1) {
            throw new NoViableAltException(mo78LT(1), getFilename());
        }
        if (this.inputState.guessing == 0) {
            this.behavior.endChildList();
        }
        match(28);
        if (this.inputState.guessing == 0) {
            this.behavior.endTree();
        }
    }

    public final void rootNode() throws RecognitionException, TokenStreamException {
        Token m74id;
        if ((mo77LA(1) == 24 || mo77LA(1) == 41) && mo77LA(2) == 36) {
            m74id = m74id();
            match(36);
            if (this.inputState.guessing == 0) {
                checkForMissingEndRule(m74id);
            }
        } else {
            if (!_tokenSet_7.member(mo77LA(1)) || !_tokenSet_11.member(mo77LA(2))) {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
            m74id = null;
        }
        terminal(m74id);
    }

    public final int ast_type_spec() throws RecognitionException, TokenStreamException {
        int LA = mo77LA(1);
        if (LA != 6 && LA != 7 && LA != 16 && LA != 19 && LA != 21 && LA != 39 && LA != 24 && LA != 25 && LA != 27 && LA != 28) {
            if (LA == 33) {
                match(33);
                if (this.inputState.guessing == 0) {
                    return 3;
                }
            } else if (LA != 34) {
                if (LA == 49) {
                    match(49);
                    if (this.inputState.guessing == 0) {
                        return 2;
                    }
                } else if (LA != 50) {
                    switch (LA) {
                        case 41:
                        case 42:
                        case 43:
                        case 44:
                            break;
                        default:
                            throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                }
            }
        }
        return 1;
    }

    private static final long[] mk_tokenSet_0() {
        return new long[]{2206556225792L, 0};
    }

    private static final long[] mk_tokenSet_1() {
        return new long[]{2472844214400L, 0};
    }

    private static final long[] mk_tokenSet_2() {
        return new long[]{1158885407195328L, 0};
    }

    private static final long[] mk_tokenSet_3() {
        return new long[]{1159461236965568L, 0};
    }

    private static final long[] mk_tokenSet_4() {
        return new long[]{1132497128128576L, 0};
    }

    private static final long[] mk_tokenSet_5() {
        return new long[]{1722479914074304L, 0};
    }

    private static final long[] mk_tokenSet_6() {
        return new long[]{1722411194597568L, 0};
    }

    private static final long[] mk_tokenSet_7() {
        return new long[]{1125899924144192L, 0};
    }

    private static final long[] mk_tokenSet_8() {
        return new long[]{1722411190386880L, 0};
    }

    private static final long[] mk_tokenSet_9() {
        return new long[]{1159444023476416L, 0};
    }

    private static final long[] mk_tokenSet_10() {
        return new long[]{2251345007067328L, 0};
    }

    private static final long[] mk_tokenSet_11() {
        return new long[]{1721861130420416L, 0};
    }
}
