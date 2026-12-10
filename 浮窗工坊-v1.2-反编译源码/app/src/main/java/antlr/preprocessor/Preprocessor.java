package antlr.preprocessor;

import antlr.LLkParser;
import antlr.NoViableAltException;
import antlr.ParserSharedInputState;
import antlr.RecognitionException;
import antlr.SemanticException;
import antlr.Token;
import antlr.TokenBuffer;
import antlr.TokenStream;
import antlr.TokenStreamException;
import antlr.collections.impl.BitSet;
import antlr.collections.impl.IndexedVector;

/* loaded from: classes2.dex */
public class Preprocessor extends LLkParser implements PreprocessorTokenTypes {
    public static final String[] _tokenNames = {"<0>", "EOF", "<2>", "NULL_TREE_LOOKAHEAD", "\"tokens\"", "HEADER_ACTION", "SUBRULE_BLOCK", "ACTION", "\"class\"", "ID", "\"extends\"", "SEMI", "TOKENS_SPEC", "OPTIONS_START", "ASSIGN_RHS", "RCURLY", "\"protected\"", "\"private\"", "\"public\"", "BANG", "ARG_ACTION", "\"returns\"", "RULE_BLOCK", "\"throws\"", "COMMA", "\"exception\"", "\"catch\"", "ALT", "ELEMENT", "LPAREN", "RPAREN", "ID_OR_KEYWORD", "CURLY_BLOCK_SCARF", "WS", "NEWLINE", "COMMENT", "SL_COMMENT", "ML_COMMENT", "CHAR_LITERAL", "STRING_LITERAL", "ESC", "DIGIT", "XDIGIT"};
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    public static final BitSet _tokenSet_2 = new BitSet(mk_tokenSet_2());
    public static final BitSet _tokenSet_3 = new BitSet(mk_tokenSet_3());
    public static final BitSet _tokenSet_4 = new BitSet(mk_tokenSet_4());
    public static final BitSet _tokenSet_5 = new BitSet(mk_tokenSet_5());
    public static final BitSet _tokenSet_6 = new BitSet(mk_tokenSet_6());
    public static final BitSet _tokenSet_7 = new BitSet(mk_tokenSet_7());
    public static final BitSet _tokenSet_8 = new BitSet(mk_tokenSet_8());
    private antlr.Tool antlrTool;

    public void setTool(antlr.Tool tool) {
        if (this.antlrTool == null) {
            this.antlrTool = tool;
            return;
        }
        throw new IllegalStateException("antlr.Tool already registered");
    }

    protected antlr.Tool getTool() {
        return this.antlrTool;
    }

    @Override // antlr.Parser
    public void reportError(String str) {
        if (getTool() != null) {
            getTool().error(str, getFilename(), -1, -1);
        } else {
            super.reportError(str);
        }
    }

    @Override // antlr.Parser
    public void reportError(RecognitionException recognitionException) {
        if (getTool() != null) {
            getTool().error(recognitionException.getErrorMessage(), recognitionException.getFilename(), recognitionException.getLine(), recognitionException.getColumn());
        } else {
            super.reportError(recognitionException);
        }
    }

    @Override // antlr.Parser
    public void reportWarning(String str) {
        if (getTool() != null) {
            getTool().warning(str, getFilename(), -1, -1);
        } else {
            super.reportWarning(str);
        }
    }

    protected Preprocessor(TokenBuffer tokenBuffer, int i) {
        super(tokenBuffer, i);
        this.tokenNames = _tokenNames;
    }

    public Preprocessor(TokenBuffer tokenBuffer) {
        this(tokenBuffer, 1);
    }

    protected Preprocessor(TokenStream tokenStream, int i) {
        super(tokenStream, i);
        this.tokenNames = _tokenNames;
    }

    public Preprocessor(TokenStream tokenStream) {
        this(tokenStream, 1);
    }

    public Preprocessor(ParserSharedInputState parserSharedInputState) {
        super(parserSharedInputState, 1);
        this.tokenNames = _tokenNames;
    }

    public final void grammarFile(Hierarchy hierarchy, String str) throws RecognitionException, TokenStreamException {
        while (mo77LA(1) == 5) {
            try {
                Token LT = mo78LT(1);
                match(5);
                hierarchy.getFile(str).addHeaderAction(LT.getText());
            } catch (RecognitionException e) {
                reportError(e);
                consume();
                consumeUntil(_tokenSet_0);
                return;
            }
        }
        int LA = mo77LA(1);
        IndexedVector indexedVector = null;
        if (LA != 1) {
            if (LA == 13) {
                indexedVector = optionSpec(null);
            } else if (LA != 7 && LA != 8) {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
        }
        while (true) {
            if (mo77LA(1) == 7 || mo77LA(1) == 8) {
                Grammar class_def = class_def(str, hierarchy);
                if (class_def != null && indexedVector != null) {
                    hierarchy.getFile(str).setOptions(indexedVector);
                }
                if (class_def != null) {
                    class_def.setFileName(str);
                    hierarchy.addGrammar(class_def);
                }
            } else {
                match(1);
                return;
            }
        }
    }

    public final IndexedVector optionSpec(Grammar grammar) throws RecognitionException, TokenStreamException {
        IndexedVector indexedVector = new IndexedVector();
        try {
            match(13);
            while (mo77LA(1) == 9) {
                Token LT = mo78LT(1);
                match(9);
                Token LT2 = mo78LT(1);
                match(14);
                Option option = new Option(LT.getText(), LT2.getText(), grammar);
                indexedVector.appendElement(option.getName(), option);
                if (grammar != null) {
                    if (LT.getText().equals("importVocab")) {
                        grammar.specifiedVocabulary = true;
                        grammar.importVocab = LT2.getText();
                    } else if (LT.getText().equals("exportVocab")) {
                        grammar.exportVocab = LT2.getText().substring(0, LT2.getText().length() - 1);
                        grammar.exportVocab = grammar.exportVocab.trim();
                    }
                }
            }
            match(15);
            return indexedVector;
        } catch (RecognitionException e) {
            reportError(e);
            consume();
            consumeUntil(_tokenSet_1);
            return indexedVector;
        }
    }

    public final Grammar class_def(String str, Hierarchy hierarchy) throws RecognitionException, TokenStreamException {
        Token LT;
        String superClass;
        Grammar grammar;
        IndexedVector indexedVector = new IndexedVector(100);
        Grammar grammar2 = null;
        r3 = null;
        r3 = null;
        r3 = null;
        IndexedVector indexedVector2 = null;
        try {
            int LA = mo77LA(1);
            if (LA == 7) {
                LT = mo78LT(1);
                match(7);
            } else {
                if (LA != 8) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                LT = null;
            }
            match(8);
            Token LT2 = mo78LT(1);
            match(9);
            match(10);
            Token LT3 = mo78LT(1);
            match(9);
            int LA2 = mo77LA(1);
            if (LA2 == 6) {
                superClass = superClass();
            } else {
                if (LA2 != 11) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                superClass = null;
            }
            match(11);
            Grammar grammar3 = hierarchy.getGrammar(LT2.getText());
            if (grammar3 != null) {
                throw new SemanticException(new StringBuffer("redefinition of grammar ").append(LT2.getText()).toString(), str, LT2.getLine(), LT2.getColumn());
            }
            try {
                grammar = new Grammar(hierarchy.getTool(), LT2.getText(), LT3.getText(), indexedVector);
            } catch (RecognitionException e) {
                e = e;
                grammar2 = grammar3;
            }
            try {
                grammar.superClass = superClass;
                if (LT != null) {
                    grammar.setPreambleAction(LT.getText());
                }
                int LA3 = mo77LA(1);
                if (LA3 != 7 && LA3 != 9 && LA3 != 12) {
                    if (LA3 == 13) {
                        indexedVector2 = optionSpec(grammar);
                    } else {
                        switch (LA3) {
                            case 16:
                            case 17:
                            case 18:
                                break;
                            default:
                                throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                    }
                }
                grammar.setOptions(indexedVector2);
                int LA4 = mo77LA(1);
                if (LA4 != 7 && LA4 != 9) {
                    if (LA4 == 12) {
                        Token LT4 = mo78LT(1);
                        match(12);
                        grammar.setTokenSection(LT4.getText());
                    } else {
                        switch (LA4) {
                            case 16:
                            case 17:
                            case 18:
                                break;
                            default:
                                throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                    }
                }
                int LA5 = mo77LA(1);
                if (LA5 == 7) {
                    Token LT5 = mo78LT(1);
                    match(7);
                    grammar.setMemberAction(LT5.getText());
                } else if (LA5 != 9) {
                    switch (LA5) {
                        case 16:
                        case 17:
                        case 18:
                            break;
                        default:
                            throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                }
                int i = 0;
                while (_tokenSet_2.member(mo77LA(1))) {
                    rule(grammar);
                    i++;
                }
                if (i >= 1) {
                    return grammar;
                }
                throw new NoViableAltException(mo78LT(1), getFilename());
            } catch (RecognitionException e2) {
                grammar2 = grammar;
                e = e2;
                reportError(e);
                consume();
                consumeUntil(_tokenSet_3);
                return grammar2;
            }
        } catch (RecognitionException e3) {
            e = e3;
        }
    }

    public final String superClass() throws RecognitionException, TokenStreamException {
        String text = mo78LT(1).getText();
        try {
            match(6);
            return text;
        } catch (RecognitionException e) {
            reportError(e);
            consume();
            consumeUntil(_tokenSet_4);
            return text;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x006c A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x007a A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0089 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x008e A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:30:0x009c A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x00b2 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00d5  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00f3  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0138 A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0141 A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x014a A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:58:0x0153 A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:61:0x015b A[Catch: RecognitionException -> 0x015f, TRY_LEAVE, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:63:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0103 A[Catch: RecognitionException -> 0x015f, TryCatch #0 {RecognitionException -> 0x015f, blocks: (B:3:0x0001, B:5:0x000a, B:6:0x000d, B:7:0x001a, B:9:0x001b, B:10:0x0034, B:13:0x0046, B:14:0x0049, B:15:0x0056, B:16:0x0057, B:17:0x005f, B:20:0x0069, B:21:0x006c, B:22:0x0079, B:23:0x007a, B:24:0x0083, B:27:0x008b, B:28:0x008e, B:29:0x009b, B:30:0x009c, B:31:0x00aa, B:37:0x00ba, B:38:0x00cf, B:42:0x00d9, B:43:0x00e6, B:44:0x00e7, B:45:0x00ed, B:48:0x00f5, B:49:0x0102, B:50:0x010a, B:52:0x0138, B:54:0x0141, B:56:0x014a, B:58:0x0153, B:59:0x0156, B:61:0x015b, B:64:0x0103, B:66:0x00bf, B:67:0x00cc, B:72:0x0023, B:73:0x002b), top: B:2:0x0001 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void rule(Grammar grammar) throws RecognitionException, TokenStreamException {
        String str;
        boolean z;
        int LA;
        Token token;
        int LA2;
        Token token2;
        int LA3;
        String str2;
        int LA4;
        IndexedVector indexedVector;
        int LA5;
        try {
            int LA6 = mo77LA(1);
            Token token3 = null;
            if (LA6 != 9) {
                switch (LA6) {
                    case 16:
                        match(16);
                        str = "protected";
                        break;
                    case 17:
                        match(17);
                        str = "private";
                        break;
                    case 18:
                        match(18);
                        str = "public";
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
            } else {
                str = null;
            }
            Token LT = mo78LT(1);
            match(9);
            int LA7 = mo77LA(1);
            if (LA7 != 7 && LA7 != 13) {
                switch (LA7) {
                    case 19:
                        match(19);
                        z = true;
                        break;
                    case 20:
                    case 21:
                    case 22:
                    case 23:
                        break;
                    default:
                        throw new NoViableAltException(mo78LT(1), getFilename());
                }
                LA = mo77LA(1);
                if (LA != 7 && LA != 13) {
                    switch (LA) {
                        case 20:
                            token = mo78LT(1);
                            match(20);
                            break;
                        case 21:
                        case 22:
                        case 23:
                            break;
                        default:
                            throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                    LA2 = mo77LA(1);
                    if (LA2 != 7 && LA2 != 13) {
                        switch (LA2) {
                            case 21:
                                match(21);
                                token2 = mo78LT(1);
                                match(20);
                                break;
                            case 22:
                            case 23:
                                break;
                            default:
                                throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                        LA3 = mo77LA(1);
                        if (LA3 != 7 || LA3 == 13 || LA3 == 22) {
                            str2 = "";
                        } else if (LA3 == 23) {
                            str2 = throwsSpec();
                        } else {
                            throw new NoViableAltException(mo78LT(1), getFilename());
                        }
                        LA4 = mo77LA(1);
                        if (LA4 != 7) {
                            if (LA4 == 13) {
                                indexedVector = optionSpec(null);
                                LA5 = mo77LA(1);
                                if (LA5 == 7) {
                                    token3 = mo78LT(1);
                                    match(7);
                                } else if (LA5 != 22) {
                                    throw new NoViableAltException(mo78LT(1), getFilename());
                                }
                                Token LT2 = mo78LT(1);
                                match(22);
                                Rule rule = new Rule(LT.getText(), new StringBuffer().append(LT2.getText()).append(exceptionGroup()).toString(), indexedVector, grammar);
                                rule.setThrowsSpec(str2);
                                if (token != null) {
                                    rule.setArgs(token.getText());
                                }
                                if (token2 != null) {
                                    rule.setReturnValue(token2.getText());
                                }
                                if (token3 != null) {
                                    rule.setInitAction(token3.getText());
                                }
                                if (z) {
                                    rule.setBang();
                                }
                                rule.setVisibility(str);
                                if (grammar != null) {
                                    grammar.addRule(rule);
                                    return;
                                }
                                return;
                            }
                            if (LA4 != 22) {
                                throw new NoViableAltException(mo78LT(1), getFilename());
                            }
                        }
                        indexedVector = null;
                        LA5 = mo77LA(1);
                        if (LA5 == 7) {
                        }
                        Token LT22 = mo78LT(1);
                        match(22);
                        Rule rule2 = new Rule(LT.getText(), new StringBuffer().append(LT22.getText()).append(exceptionGroup()).toString(), indexedVector, grammar);
                        rule2.setThrowsSpec(str2);
                        if (token != null) {
                        }
                        if (token2 != null) {
                        }
                        if (token3 != null) {
                        }
                        if (z) {
                        }
                        rule2.setVisibility(str);
                        if (grammar != null) {
                        }
                    }
                    token2 = null;
                    LA3 = mo77LA(1);
                    if (LA3 != 7) {
                    }
                    str2 = "";
                    LA4 = mo77LA(1);
                    if (LA4 != 7) {
                    }
                    indexedVector = null;
                    LA5 = mo77LA(1);
                    if (LA5 == 7) {
                    }
                    Token LT222 = mo78LT(1);
                    match(22);
                    Rule rule22 = new Rule(LT.getText(), new StringBuffer().append(LT222.getText()).append(exceptionGroup()).toString(), indexedVector, grammar);
                    rule22.setThrowsSpec(str2);
                    if (token != null) {
                    }
                    if (token2 != null) {
                    }
                    if (token3 != null) {
                    }
                    if (z) {
                    }
                    rule22.setVisibility(str);
                    if (grammar != null) {
                    }
                }
                token = null;
                LA2 = mo77LA(1);
                if (LA2 != 7) {
                    switch (LA2) {
                    }
                    LA3 = mo77LA(1);
                    if (LA3 != 7) {
                    }
                    str2 = "";
                    LA4 = mo77LA(1);
                    if (LA4 != 7) {
                    }
                    indexedVector = null;
                    LA5 = mo77LA(1);
                    if (LA5 == 7) {
                    }
                    Token LT2222 = mo78LT(1);
                    match(22);
                    Rule rule222 = new Rule(LT.getText(), new StringBuffer().append(LT2222.getText()).append(exceptionGroup()).toString(), indexedVector, grammar);
                    rule222.setThrowsSpec(str2);
                    if (token != null) {
                    }
                    if (token2 != null) {
                    }
                    if (token3 != null) {
                    }
                    if (z) {
                    }
                    rule222.setVisibility(str);
                    if (grammar != null) {
                    }
                }
                token2 = null;
                LA3 = mo77LA(1);
                if (LA3 != 7) {
                }
                str2 = "";
                LA4 = mo77LA(1);
                if (LA4 != 7) {
                }
                indexedVector = null;
                LA5 = mo77LA(1);
                if (LA5 == 7) {
                }
                Token LT22222 = mo78LT(1);
                match(22);
                Rule rule2222 = new Rule(LT.getText(), new StringBuffer().append(LT22222.getText()).append(exceptionGroup()).toString(), indexedVector, grammar);
                rule2222.setThrowsSpec(str2);
                if (token != null) {
                }
                if (token2 != null) {
                }
                if (token3 != null) {
                }
                if (z) {
                }
                rule2222.setVisibility(str);
                if (grammar != null) {
                }
            }
            z = false;
            LA = mo77LA(1);
            if (LA != 7) {
                switch (LA) {
                }
                LA2 = mo77LA(1);
                if (LA2 != 7) {
                }
                token2 = null;
                LA3 = mo77LA(1);
                if (LA3 != 7) {
                }
                str2 = "";
                LA4 = mo77LA(1);
                if (LA4 != 7) {
                }
                indexedVector = null;
                LA5 = mo77LA(1);
                if (LA5 == 7) {
                }
                Token LT222222 = mo78LT(1);
                match(22);
                Rule rule22222 = new Rule(LT.getText(), new StringBuffer().append(LT222222.getText()).append(exceptionGroup()).toString(), indexedVector, grammar);
                rule22222.setThrowsSpec(str2);
                if (token != null) {
                }
                if (token2 != null) {
                }
                if (token3 != null) {
                }
                if (z) {
                }
                rule22222.setVisibility(str);
                if (grammar != null) {
                }
            }
            token = null;
            LA2 = mo77LA(1);
            if (LA2 != 7) {
            }
            token2 = null;
            LA3 = mo77LA(1);
            if (LA3 != 7) {
            }
            str2 = "";
            LA4 = mo77LA(1);
            if (LA4 != 7) {
            }
            indexedVector = null;
            LA5 = mo77LA(1);
            if (LA5 == 7) {
            }
            Token LT2222222 = mo78LT(1);
            match(22);
            Rule rule222222 = new Rule(LT.getText(), new StringBuffer().append(LT2222222.getText()).append(exceptionGroup()).toString(), indexedVector, grammar);
            rule222222.setThrowsSpec(str2);
            if (token != null) {
            }
            if (token2 != null) {
            }
            if (token3 != null) {
            }
            if (z) {
            }
            rule222222.setVisibility(str);
            if (grammar != null) {
            }
        } catch (RecognitionException e) {
            reportError(e);
            consume();
            consumeUntil(_tokenSet_5);
        }
    }

    public final String throwsSpec() throws RecognitionException, TokenStreamException {
        String str = "throws ";
        try {
            match(23);
            Token LT = mo78LT(1);
            match(9);
            str = new StringBuffer("throws ").append(LT.getText()).toString();
            while (mo77LA(1) == 24) {
                match(24);
                Token LT2 = mo78LT(1);
                match(9);
                str = new StringBuffer().append(str).append(",").append(LT2.getText()).toString();
            }
            return str;
        } catch (RecognitionException e) {
            reportError(e);
            consume();
            consumeUntil(_tokenSet_6);
            return str;
        }
    }

    public final String exceptionGroup() throws RecognitionException, TokenStreamException {
        String str = "";
        while (mo77LA(1) == 25) {
            try {
                str = new StringBuffer().append(str).append(exceptionSpec()).toString();
            } catch (RecognitionException e) {
                reportError(e);
                consume();
                consumeUntil(_tokenSet_5);
                return str;
            }
        }
        return str;
    }

    public final String exceptionSpec() throws RecognitionException, TokenStreamException {
        String stringBuffer = new StringBuffer().append(System.getProperty("line.separator")).append("exception ").toString();
        try {
            match(25);
            int LA = mo77LA(1);
            if (LA != 1) {
                if (LA == 20) {
                    Token LT = mo78LT(1);
                    match(20);
                    stringBuffer = new StringBuffer().append(stringBuffer).append(LT.getText()).toString();
                } else if (LA != 7 && LA != 8 && LA != 9 && LA != 25 && LA != 26) {
                    switch (LA) {
                        case 16:
                        case 17:
                        case 18:
                            break;
                        default:
                            throw new NoViableAltException(mo78LT(1), getFilename());
                    }
                }
            }
            while (mo77LA(1) == 26) {
                stringBuffer = new StringBuffer().append(stringBuffer).append(exceptionHandler()).toString();
            }
            return stringBuffer;
        } catch (RecognitionException e) {
            reportError(e);
            consume();
            consumeUntil(_tokenSet_7);
            return stringBuffer;
        }
    }

    public final String exceptionHandler() throws RecognitionException, TokenStreamException {
        try {
            match(26);
            Token LT = mo78LT(1);
            match(20);
            Token LT2 = mo78LT(1);
            match(7);
            return new StringBuffer().append(System.getProperty("line.separator")).append("catch ").append(LT.getText()).append(" ").append(LT2.getText()).toString();
        } catch (RecognitionException e) {
            this.reportError(e);
            this.consume();
            this.consumeUntil(_tokenSet_8);
            return null;
        }
    }

    private static final long[] mk_tokenSet_0() {
        return new long[]{2, 0};
    }

    private static final long[] mk_tokenSet_1() {
        return new long[]{4658050, 0};
    }

    private static final long[] mk_tokenSet_2() {
        return new long[]{459264, 0};
    }

    private static final long[] mk_tokenSet_3() {
        return new long[]{386, 0};
    }

    private static final long[] mk_tokenSet_4() {
        return new long[]{2048, 0};
    }

    private static final long[] mk_tokenSet_5() {
        return new long[]{459650, 0};
    }

    private static final long[] mk_tokenSet_6() {
        return new long[]{4202624, 0};
    }

    private static final long[] mk_tokenSet_7() {
        return new long[]{34014082, 0};
    }

    private static final long[] mk_tokenSet_8() {
        return new long[]{101122946, 0};
    }
}
