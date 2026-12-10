package antlr.actions.csharp;

import antlr.ActionTransInfo;
import antlr.ByteBuffer;
import antlr.CharBuffer;
import antlr.CharScanner;
import antlr.CharStreamException;
import antlr.CharStreamIOException;
import antlr.CodeGenerator;
import antlr.InputBuffer;
import antlr.LexerSharedInputState;
import antlr.NoViableAltForCharException;
import antlr.RecognitionException;
import antlr.RuleBlock;
import antlr.Token;
import antlr.TokenStream;
import antlr.TokenStreamException;
import antlr.TokenStreamIOException;
import antlr.TokenStreamRecognitionException;
import antlr.Tool;
import antlr.collections.impl.BitSet;
import com.reandroid.arsc.value.ResConfigBase;
import com.reandroid.json.HTTP;
import java.io.InputStream;
import java.io.Reader;
import java.io.StringReader;
import java.util.Hashtable;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class ActionLexer extends CharScanner implements ActionLexerTokenTypes, TokenStream {
    private Tool antlrTool;
    protected RuleBlock currentRule;
    protected CodeGenerator generator;
    protected int lineOffset;
    ActionTransInfo transInfo;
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
    public static final BitSet _tokenSet_12 = new BitSet(mk_tokenSet_12());
    public static final BitSet _tokenSet_13 = new BitSet(mk_tokenSet_13());
    public static final BitSet _tokenSet_14 = new BitSet(mk_tokenSet_14());
    public static final BitSet _tokenSet_15 = new BitSet(mk_tokenSet_15());
    public static final BitSet _tokenSet_16 = new BitSet(mk_tokenSet_16());
    public static final BitSet _tokenSet_17 = new BitSet(mk_tokenSet_17());
    public static final BitSet _tokenSet_18 = new BitSet(mk_tokenSet_18());
    public static final BitSet _tokenSet_19 = new BitSet(mk_tokenSet_19());
    public static final BitSet _tokenSet_20 = new BitSet(mk_tokenSet_20());
    public static final BitSet _tokenSet_21 = new BitSet(mk_tokenSet_21());
    public static final BitSet _tokenSet_22 = new BitSet(mk_tokenSet_22());
    public static final BitSet _tokenSet_23 = new BitSet(mk_tokenSet_23());
    public static final BitSet _tokenSet_24 = new BitSet(mk_tokenSet_24());
    public static final BitSet _tokenSet_25 = new BitSet(mk_tokenSet_25());
    public static final BitSet _tokenSet_26 = new BitSet(mk_tokenSet_26());

    public ActionLexer(String str, RuleBlock ruleBlock, CodeGenerator codeGenerator, ActionTransInfo actionTransInfo) {
        this(new StringReader(str));
        this.currentRule = ruleBlock;
        this.generator = codeGenerator;
        this.transInfo = actionTransInfo;
    }

    public void setLineOffset(int i) {
        setLine(i);
    }

    public void setTool(Tool tool) {
        this.antlrTool = tool;
    }

    @Override // antlr.CharScanner
    public void reportError(RecognitionException recognitionException) {
        this.antlrTool.error(new StringBuffer("Syntax error in action: ").append(recognitionException).toString(), getFilename(), getLine(), getColumn());
    }

    @Override // antlr.CharScanner
    public void reportError(String str) {
        this.antlrTool.error(str, getFilename(), getLine(), getColumn());
    }

    @Override // antlr.CharScanner
    public void reportWarning(String str) {
        String filename = getFilename();
        Tool tool = this.antlrTool;
        if (filename == null) {
            tool.warning(str);
        } else {
            tool.warning(str, getFilename(), getLine(), getColumn());
        }
    }

    public ActionLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public ActionLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public ActionLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public ActionLexer(LexerSharedInputState lexerSharedInputState) {
        super(lexerSharedInputState);
        this.lineOffset = 0;
        this.caseSensitiveLiterals = true;
        setCaseSensitive(true);
        this.literals = new Hashtable();
    }

    @Override // antlr.TokenStream
    public Token nextToken() throws TokenStreamException {
        do {
            resetText();
            try {
                try {
                    if (mo75LA(1) >= 3 && mo75LA(1) <= 255) {
                        mACTION(true);
                        Token token = this._returnToken;
                    } else {
                        if (mo75LA(1) != 65535) {
                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                        }
                        uponEOF();
                        this._returnToken = makeToken(1);
                    }
                } catch (RecognitionException e) {
                    throw new TokenStreamRecognitionException(e);
                }
            } catch (CharStreamException e2) {
                if (e2 instanceof CharStreamIOException) {
                    throw new TokenStreamIOException(((CharStreamIOException) e2).f204io);
                }
                throw new TokenStreamException(e2.getMessage());
            }
        } while (this._returnToken == null);
        this._returnToken.setType(this._returnToken.getType());
        return this._returnToken;
    }

    public final void mACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (true) {
            char LA = mo75LA(1);
            if (LA == '#') {
                mAST_ITEM(false);
            } else if (LA == '$') {
                mTEXT_ITEM(false);
            } else if (!_tokenSet_0.member(mo75LA(1))) {
                break;
            } else {
                mSTUFF(false);
            }
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(4);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mSTUFF(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        char LA = mo75LA(1);
        if (LA == '\n') {
            match('\n');
            newline();
        } else if (LA == '\"') {
            mSTRING(false);
        } else if (LA == '\'') {
            mCHAR(false);
        } else if (mo75LA(1) == '/' && (mo75LA(2) == '*' || mo75LA(2) == '/')) {
            mCOMMENT(false);
        } else if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
            match(HTTP.CRLF);
            newline();
        } else if (mo75LA(1) == '\\' && mo75LA(2) == '#') {
            match('\\');
            match('#');
            this.text.setLength(length);
            this.text.append("#");
        } else {
            if (mo75LA(1) == '/') {
                BitSet bitSet = _tokenSet_1;
                if (bitSet.member(mo75LA(2))) {
                    match('/');
                    match(bitSet);
                }
            }
            if (mo75LA(1) == '\r') {
                match('\r');
                newline();
            } else {
                BitSet bitSet2 = _tokenSet_2;
                if (bitSet2.member(mo75LA(1))) {
                    match(bitSet2);
                } else {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
            }
        }
        if (z) {
            token = makeToken(5);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x012c  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0135  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mAST_ITEM(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        String text;
        String mapTreeId;
        Token token;
        int length = this.text.length();
        if (mo75LA(1) == '#' && mo75LA(2) == '(') {
            int length2 = this.text.length();
            match('#');
            this.text.setLength(length2);
            mTREE(true);
            Token token2 = this._returnToken;
        } else if (mo75LA(1) == '#' && _tokenSet_3.member(mo75LA(2))) {
            int length3 = this.text.length();
            match('#');
            this.text.setLength(length3);
            char LA = mo75LA(1);
            if (LA != '\t' && LA != '\n' && LA != '\r' && LA != ' ') {
                if (LA != '_') {
                    switch (LA) {
                        default:
                            switch (LA) {
                                case 'a':
                                case 'b':
                                case 'c':
                                case 'd':
                                case 'e':
                                case 'f':
                                case 'g':
                                case 'h':
                                case 'i':
                                case 'j':
                                case 'k':
                                case 'l':
                                case 'm':
                                case 'n':
                                case 'o':
                                case 'p':
                                case 'q':
                                case 'r':
                                case 's':
                                case 't':
                                case 'u':
                                case 'v':
                                case 'w':
                                case 'x':
                                case 'y':
                                case 'z':
                                    break;
                                default:
                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                            }
                        case 'A':
                        case 'B':
                        case 'C':
                        case 'D':
                        case 'E':
                        case 'F':
                        case 'G':
                        case 'H':
                        case 'I':
                        case 'J':
                        case 'K':
                        case 'L':
                        case 'M':
                        case 'N':
                        case 'O':
                        case 'P':
                        case 'Q':
                        case 'R':
                        case 'S':
                        case 'T':
                        case 'U':
                        case 'V':
                        case 'W':
                        case 'X':
                        case 'Y':
                        case 'Z':
                            mID(true);
                            Token token3 = this._returnToken;
                            text = token3.getText();
                            mapTreeId = this.generator.mapTreeId(token3.getText(), this.transInfo);
                            if (mapTreeId == null && !text.equals(mapTreeId)) {
                                this.text.setLength(length);
                                this.text.append(mapTreeId);
                            } else if (!text.equals("define") || text.equals("undef") || text.equals("if") || text.equals("elif") || text.equals("else") || text.equals("endif") || text.equals("line") || text.equals("error") || text.equals("warning") || text.equals(ResConfigBase.NAME_region) || text.equals("endregion")) {
                                this.text.setLength(length);
                                this.text.append(new StringBuffer("#").append(text).toString());
                            }
                            if (_tokenSet_4.member(mo75LA(1))) {
                                mWS(false);
                            }
                            if (mo75LA(1) == '=') {
                                mVAR_ASSIGN(false);
                                break;
                            }
                            break;
                    }
                }
            } else {
                mWS(false);
            }
            mID(true);
            Token token32 = this._returnToken;
            text = token32.getText();
            mapTreeId = this.generator.mapTreeId(token32.getText(), this.transInfo);
            if (mapTreeId == null) {
            }
            if (!text.equals("define")) {
            }
            this.text.setLength(length);
            this.text.append(new StringBuffer("#").append(text).toString());
            if (_tokenSet_4.member(mo75LA(1))) {
            }
            if (mo75LA(1) == '=') {
            }
        } else if (mo75LA(1) == '#' && mo75LA(2) == '[') {
            int length4 = this.text.length();
            match('#');
            this.text.setLength(length4);
            mAST_CONSTRUCTOR(true);
            Token token4 = this._returnToken;
        } else if (mo75LA(1) == '#' && mo75LA(2) == '#') {
            match("##");
            if (this.currentRule != null) {
                String stringBuffer = new StringBuffer().append(this.currentRule.getRuleName()).append("_AST").toString();
                this.text.setLength(length);
                this.text.append(stringBuffer);
                ActionTransInfo actionTransInfo = this.transInfo;
                if (actionTransInfo != null) {
                    actionTransInfo.refRuleRoot = stringBuffer;
                }
            } else {
                reportWarning("\"##\" not valid in this context");
                this.text.setLength(length);
                this.text.append("##");
            }
            if (_tokenSet_4.member(mo75LA(1))) {
                mWS(false);
            }
            if (mo75LA(1) == '=') {
                mVAR_ASSIGN(false);
            }
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(6);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mTEXT_ITEM(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        Token token2;
        Token token3;
        int length = this.text.length();
        if (mo75LA(1) == '$' && mo75LA(2) == 'F' && mo75LA(3) == 'O') {
            match("$FOLLOW");
            if (!_tokenSet_5.member(mo75LA(1)) || !_tokenSet_6.member(mo75LA(2)) || mo75LA(3) < 3 || mo75LA(3) > 255) {
                token3 = null;
            } else {
                char LA = mo75LA(1);
                if (LA == '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
                    mWS(false);
                } else if (LA != '(') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                match('(');
                mTEXT_ARG(true);
                token3 = this._returnToken;
                match(')');
            }
            String ruleName = this.currentRule.getRuleName();
            if (token3 != null) {
                ruleName = token3.getText();
            }
            String fOLLOWBitSet = this.generator.getFOLLOWBitSet(ruleName, 1);
            if (fOLLOWBitSet == null) {
                reportError(new StringBuffer("$FOLLOW(").append(ruleName).append("): unknown rule or bad lookahead computation").toString());
            } else {
                this.text.setLength(length);
                this.text.append(fOLLOWBitSet);
            }
        } else if (mo75LA(1) == '$' && mo75LA(2) == 'F' && mo75LA(3) == 'I') {
            match("$FIRST");
            if (!_tokenSet_5.member(mo75LA(1)) || !_tokenSet_6.member(mo75LA(2)) || mo75LA(3) < 3 || mo75LA(3) > 255) {
                token = null;
            } else {
                char LA2 = mo75LA(1);
                if (LA2 == '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
                    mWS(false);
                } else if (LA2 != '(') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                match('(');
                mTEXT_ARG(true);
                token = this._returnToken;
                match(')');
            }
            String ruleName2 = this.currentRule.getRuleName();
            if (token != null) {
                ruleName2 = token.getText();
            }
            String fIRSTBitSet = this.generator.getFIRSTBitSet(ruleName2, 1);
            if (fIRSTBitSet == null) {
                reportError(new StringBuffer("$FIRST(").append(ruleName2).append("): unknown rule or bad lookahead computation").toString());
            } else {
                this.text.setLength(length);
                this.text.append(fIRSTBitSet);
            }
        } else if (mo75LA(1) == '$' && mo75LA(2) == 'a') {
            match("$append");
            char LA3 = mo75LA(1);
            if (LA3 == '\t' || LA3 == '\n' || LA3 == '\r' || LA3 == ' ') {
                mWS(false);
            } else if (LA3 != '(') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            match('(');
            mTEXT_ARG(true);
            Token token4 = this._returnToken;
            match(')');
            String stringBuffer = new StringBuffer("text.Append(").append(token4.getText()).append(")").toString();
            this.text.setLength(length);
            this.text.append(stringBuffer);
        } else if (mo75LA(1) == '$' && mo75LA(2) == 's') {
            match("$set");
            if (mo75LA(1) == 'T' && mo75LA(2) == 'e') {
                match("Text");
                char LA4 = mo75LA(1);
                if (LA4 == '\t' || LA4 == '\n' || LA4 == '\r' || LA4 == ' ') {
                    mWS(false);
                } else if (LA4 != '(') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                match('(');
                mTEXT_ARG(true);
                Token token5 = this._returnToken;
                match(')');
                String stringBuffer2 = new StringBuffer("text.Length = _begin; text.Append(").append(token5.getText()).append(")").toString();
                this.text.setLength(length);
                this.text.append(stringBuffer2);
            } else if (mo75LA(1) == 'T' && mo75LA(2) == 'o') {
                match("Token");
                char LA5 = mo75LA(1);
                if (LA5 == '\t' || LA5 == '\n' || LA5 == '\r' || LA5 == ' ') {
                    mWS(false);
                } else if (LA5 != '(') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                match('(');
                mTEXT_ARG(true);
                Token token6 = this._returnToken;
                match(')');
                String stringBuffer3 = new StringBuffer("_token = ").append(token6.getText()).toString();
                this.text.setLength(length);
                this.text.append(stringBuffer3);
            } else if (mo75LA(1) == 'T' && mo75LA(2) == 'y') {
                match("Type");
                char LA6 = mo75LA(1);
                if (LA6 == '\t' || LA6 == '\n' || LA6 == '\r' || LA6 == ' ') {
                    mWS(false);
                } else if (LA6 != '(') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                match('(');
                mTEXT_ARG(true);
                Token token7 = this._returnToken;
                match(')');
                String stringBuffer4 = new StringBuffer("_ttype = ").append(token7.getText()).toString();
                this.text.setLength(length);
                this.text.append(stringBuffer4);
            } else {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
        } else if (mo75LA(1) == '$' && mo75LA(2) == 'g') {
            match("$getText");
            this.text.setLength(length);
            this.text.append("text.ToString(_begin, text.Length-_begin)");
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token2 = makeToken(7);
            token2.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token2 = null;
        }
        this._returnToken = token2;
    }

    protected final void mCOMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        if (mo75LA(1) == '/' && mo75LA(2) == '/') {
            mSL_COMMENT(false);
        } else if (mo75LA(1) == '/' && mo75LA(2) == '*') {
            mML_COMMENT(false);
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(19);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mSTRING(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(Typography.quote);
        while (true) {
            if (mo75LA(1) == '\\') {
                mESC(false);
            } else if (!_tokenSet_7.member(mo75LA(1))) {
                break;
            } else {
                matchNot(Typography.quote);
            }
        }
        match(Typography.quote);
        if (z) {
            token = makeToken(23);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mCHAR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('\'');
        if (mo75LA(1) == '\\') {
            mESC(false);
        } else if (_tokenSet_8.member(mo75LA(1))) {
            matchNot('\'');
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        match('\'');
        if (z) {
            token = makeToken(22);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Failed to find switch 'out' block (already processed)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.calcSwitchOut(SwitchRegionMaker.java:202)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:61)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.processFallThroughCases(SwitchRegionMaker.java:105)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:64)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:94)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:100)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:94)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeEndlessLoop(LoopRegionMaker.java:281)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:64)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    protected final void mTREE(boolean r17) throws antlr.RecognitionException, antlr.CharStreamException, antlr.TokenStreamException {
        /*
            Method dump skipped, instructions count: 652
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: antlr.actions.csharp.ActionLexer.mTREE(boolean):void");
    }

    protected final void mWS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (true) {
            if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
                match('\r');
                match('\n');
                newline();
            } else if (mo75LA(1) == ' ') {
                match(' ');
            } else if (mo75LA(1) == '\t') {
                match('\t');
            } else if (mo75LA(1) == '\r') {
                match('\r');
                newline();
            } else {
                if (mo75LA(1) != '\n') {
                    break;
                }
                match('\n');
                newline();
            }
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(28);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mID(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        switch (mo75LA(1)) {
            case 'A':
            case 'B':
            case 'C':
            case 'D':
            case 'E':
            case 'F':
            case 'G':
            case 'H':
            case 'I':
            case 'J':
            case 'K':
            case 'L':
            case 'M':
            case 'N':
            case 'O':
            case 'P':
            case 'Q':
            case 'R':
            case 'S':
            case 'T':
            case 'U':
            case 'V':
            case 'W':
            case 'X':
            case 'Y':
            case 'Z':
                matchRange('A', 'Z');
                break;
            case '[':
            case '\\':
            case ']':
            case '^':
            case '`':
            default:
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            case '_':
                match('_');
                break;
            case 'a':
            case 'b':
            case 'c':
            case 'd':
            case 'e':
            case 'f':
            case 'g':
            case 'h':
            case 'i':
            case 'j':
            case 'k':
            case 'l':
            case 'm':
            case 'n':
            case 'o':
            case 'p':
            case 'q':
            case 'r':
            case 's':
            case 't':
            case 'u':
            case 'v':
            case 'w':
            case 'x':
            case 'y':
            case 'z':
                matchRange('a', 'z');
                break;
        }
        while (_tokenSet_9.member(mo75LA(1))) {
            char LA = mo75LA(1);
            if (LA != '_') {
                switch (LA) {
                    case '0':
                    case '1':
                    case '2':
                    case '3':
                    case '4':
                    case '5':
                    case '6':
                    case '7':
                    case '8':
                    case '9':
                        matchRange('0', '9');
                        break;
                    default:
                        switch (LA) {
                            case 'A':
                            case 'B':
                            case 'C':
                            case 'D':
                            case 'E':
                            case 'F':
                            case 'G':
                            case 'H':
                            case 'I':
                            case 'J':
                            case 'K':
                            case 'L':
                            case 'M':
                            case 'N':
                            case 'O':
                            case 'P':
                            case 'Q':
                            case 'R':
                            case 'S':
                            case 'T':
                            case 'U':
                            case 'V':
                            case 'W':
                            case 'X':
                            case 'Y':
                            case 'Z':
                                matchRange('A', 'Z');
                                break;
                            default:
                                switch (LA) {
                                    case 'a':
                                    case 'b':
                                    case 'c':
                                    case 'd':
                                    case 'e':
                                    case 'f':
                                    case 'g':
                                    case 'h':
                                    case 'i':
                                    case 'j':
                                    case 'k':
                                    case 'l':
                                    case 'm':
                                    case 'n':
                                    case 'o':
                                    case 'p':
                                    case 'q':
                                    case 'r':
                                    case 's':
                                    case 't':
                                    case 'u':
                                    case 'v':
                                    case 'w':
                                    case 'x':
                                    case 'y':
                                    case 'z':
                                        matchRange('a', 'z');
                                        break;
                                    default:
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                }
                        }
                }
            } else {
                match('_');
            }
        }
        if (z) {
            token = makeToken(17);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mVAR_ASSIGN(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        ActionTransInfo actionTransInfo;
        int length = this.text.length();
        match('=');
        if (mo75LA(1) != '=' && (actionTransInfo = this.transInfo) != null && actionTransInfo.refRuleRoot != null) {
            this.transInfo.assignToRoot = true;
        }
        if (z) {
            token = makeToken(18);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Removed duplicated region for block: B:47:0x0124 A[FALL_THROUGH] */
    /* JADX WARN: Removed duplicated region for block: B:90:0x0204 A[FALL_THROUGH] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mAST_CONSTRUCTOR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        Token token2;
        char LA;
        Token token3;
        char LA2;
        int length = this.text.length();
        int length2 = this.text.length();
        match('[');
        this.text.setLength(length2);
        char LA3 = mo75LA(1);
        if (LA3 == '\t' || LA3 == '\n' || LA3 == '\r' || LA3 == ' ') {
            int length3 = this.text.length();
            mWS(false);
            this.text.setLength(length3);
        } else if (LA3 != '(' && LA3 != '_' && LA3 != '\"' && LA3 != '#') {
            switch (LA3) {
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                    break;
                default:
                    switch (LA3) {
                        case 'A':
                        case 'B':
                        case 'C':
                        case 'D':
                        case 'E':
                        case 'F':
                        case 'G':
                        case 'H':
                        case 'I':
                        case 'J':
                        case 'K':
                        case 'L':
                        case 'M':
                        case 'N':
                        case 'O':
                        case 'P':
                        case 'Q':
                        case 'R':
                        case 'S':
                        case 'T':
                        case 'U':
                        case 'V':
                        case 'W':
                        case 'X':
                        case 'Y':
                        case 'Z':
                        case '[':
                            break;
                        default:
                            switch (LA3) {
                                case 'a':
                                case 'b':
                                case 'c':
                                case 'd':
                                case 'e':
                                case 'f':
                                case 'g':
                                case 'h':
                                case 'i':
                                case 'j':
                                case 'k':
                                case 'l':
                                case 'm':
                                case 'n':
                                case 'o':
                                case 'p':
                                case 'q':
                                case 'r':
                                case 's':
                                case 't':
                                case 'u':
                                case 'v':
                                case 'w':
                                case 'x':
                                case 'y':
                                case 'z':
                                    break;
                                default:
                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                            }
                    }
            }
        }
        int length4 = this.text.length();
        mAST_CTOR_ELEMENT(true);
        this.text.setLength(length4);
        Token token4 = this._returnToken;
        char LA4 = mo75LA(1);
        if (LA4 == '\t' || LA4 == '\n' || LA4 == '\r' || LA4 == ' ') {
            int length5 = this.text.length();
            mWS(false);
            this.text.setLength(length5);
        } else if (LA4 != ',' && LA4 != ']') {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (mo75LA(1) == ',' && _tokenSet_10.member(mo75LA(2)) && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
            int length6 = this.text.length();
            match(',');
            this.text.setLength(length6);
            char LA5 = mo75LA(1);
            if (LA5 != '\t' && LA5 != '\n' && LA5 != '\r' && LA5 != ' ') {
                if (LA5 != '(' && LA5 != '_' && LA5 != '\"' && LA5 != '#') {
                    switch (LA5) {
                        default:
                            switch (LA5) {
                                default:
                                    switch (LA5) {
                                        case 'a':
                                        case 'b':
                                        case 'c':
                                        case 'd':
                                        case 'e':
                                        case 'f':
                                        case 'g':
                                        case 'h':
                                        case 'i':
                                        case 'j':
                                        case 'k':
                                        case 'l':
                                        case 'm':
                                        case 'n':
                                        case 'o':
                                        case 'p':
                                        case 'q':
                                        case 'r':
                                        case 's':
                                        case 't':
                                        case 'u':
                                        case 'v':
                                        case 'w':
                                        case 'x':
                                        case 'y':
                                        case 'z':
                                            break;
                                        default:
                                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                    }
                                case 'A':
                                case 'B':
                                case 'C':
                                case 'D':
                                case 'E':
                                case 'F':
                                case 'G':
                                case 'H':
                                case 'I':
                                case 'J':
                                case 'K':
                                case 'L':
                                case 'M':
                                case 'N':
                                case 'O':
                                case 'P':
                                case 'Q':
                                case 'R':
                                case 'S':
                                case 'T':
                                case 'U':
                                case 'V':
                                case 'W':
                                case 'X':
                                case 'Y':
                                case 'Z':
                                case '[':
                                    int length7 = this.text.length();
                                    mAST_CTOR_ELEMENT(true);
                                    this.text.setLength(length7);
                                    token = this._returnToken;
                                    LA2 = mo75LA(1);
                                    if (LA2 != '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
                                        int length8 = this.text.length();
                                        mWS(false);
                                        this.text.setLength(length8);
                                        break;
                                    } else if (LA2 != ',' && LA2 != ']') {
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                    }
                                    break;
                            }
                        case '0':
                        case '1':
                        case '2':
                        case '3':
                        case '4':
                        case '5':
                        case '6':
                        case '7':
                        case '8':
                        case '9':
                            break;
                    }
                }
            } else {
                int length9 = this.text.length();
                mWS(false);
                this.text.setLength(length9);
            }
            int length72 = this.text.length();
            mAST_CTOR_ELEMENT(true);
            this.text.setLength(length72);
            token = this._returnToken;
            LA2 = mo75LA(1);
            if (LA2 != '\t') {
            }
            int length82 = this.text.length();
            mWS(false);
            this.text.setLength(length82);
        } else {
            if (mo75LA(1) != ',' && mo75LA(1) != ']') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            token = null;
        }
        char LA6 = mo75LA(1);
        if (LA6 == ',') {
            int length10 = this.text.length();
            match(',');
            this.text.setLength(length10);
            char LA7 = mo75LA(1);
            if (LA7 != '\t' && LA7 != '\n' && LA7 != '\r' && LA7 != ' ') {
                if (LA7 != '(' && LA7 != '_' && LA7 != '\"' && LA7 != '#') {
                    switch (LA7) {
                        default:
                            switch (LA7) {
                                default:
                                    switch (LA7) {
                                        case 'a':
                                        case 'b':
                                        case 'c':
                                        case 'd':
                                        case 'e':
                                        case 'f':
                                        case 'g':
                                        case 'h':
                                        case 'i':
                                        case 'j':
                                        case 'k':
                                        case 'l':
                                        case 'm':
                                        case 'n':
                                        case 'o':
                                        case 'p':
                                        case 'q':
                                        case 'r':
                                        case 's':
                                        case 't':
                                        case 'u':
                                        case 'v':
                                        case 'w':
                                        case 'x':
                                        case 'y':
                                        case 'z':
                                            break;
                                        default:
                                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                    }
                                case 'A':
                                case 'B':
                                case 'C':
                                case 'D':
                                case 'E':
                                case 'F':
                                case 'G':
                                case 'H':
                                case 'I':
                                case 'J':
                                case 'K':
                                case 'L':
                                case 'M':
                                case 'N':
                                case 'O':
                                case 'P':
                                case 'Q':
                                case 'R':
                                case 'S':
                                case 'T':
                                case 'U':
                                case 'V':
                                case 'W':
                                case 'X':
                                case 'Y':
                                case 'Z':
                                case '[':
                                    int length11 = this.text.length();
                                    mAST_CTOR_ELEMENT(true);
                                    this.text.setLength(length11);
                                    token2 = this._returnToken;
                                    LA = mo75LA(1);
                                    if (LA != '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
                                        int length12 = this.text.length();
                                        mWS(false);
                                        this.text.setLength(length12);
                                        break;
                                    } else if (LA != ']') {
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                    }
                                    break;
                            }
                        case '0':
                        case '1':
                        case '2':
                        case '3':
                        case '4':
                        case '5':
                        case '6':
                        case '7':
                        case '8':
                        case '9':
                            break;
                    }
                }
            } else {
                int length13 = this.text.length();
                mWS(false);
                this.text.setLength(length13);
            }
            int length112 = this.text.length();
            mAST_CTOR_ELEMENT(true);
            this.text.setLength(length112);
            token2 = this._returnToken;
            LA = mo75LA(1);
            if (LA != '\t') {
            }
            int length122 = this.text.length();
            mWS(false);
            this.text.setLength(length122);
        } else {
            if (LA6 != ']') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            token2 = null;
        }
        int length14 = this.text.length();
        match(']');
        this.text.setLength(length14);
        String processStringForASTConstructor = this.generator.processStringForASTConstructor(token4.getText());
        if (token != null) {
            processStringForASTConstructor = new StringBuffer().append(processStringForASTConstructor).append(",").append(token.getText()).toString();
        }
        if (token2 != null) {
            processStringForASTConstructor = new StringBuffer().append(processStringForASTConstructor).append(",").append(token2.getText()).toString();
        }
        this.text.setLength(length);
        this.text.append(this.generator.getASTCreateString(null, processStringForASTConstructor));
        if (z) {
            token3 = makeToken(10);
            token3.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token3 = null;
        }
        this._returnToken = token3;
    }

    /* JADX WARN: Code restructure failed: missing block: B:46:0x00b5, code lost:
    
        if (r9 == false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x00b7, code lost:
    
        r9 = makeToken(13);
        r9.setText(new java.lang.String(r8.text.getBuffer(), r0, r8.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00d2, code lost:
    
        r8._returnToken = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x00d4, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x00d1, code lost:
    
        r9 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mTEXT_ARG(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        char LA = mo75LA(1);
        if (LA == '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
            mWS(false);
        } else if (LA != '\"' && LA != '$' && LA != '\'' && LA != '+' && LA != '_') {
            switch (LA) {
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                    break;
                default:
                    switch (LA) {
                        case 'A':
                        case 'B':
                        case 'C':
                        case 'D':
                        case 'E':
                        case 'F':
                        case 'G':
                        case 'H':
                        case 'I':
                        case 'J':
                        case 'K':
                        case 'L':
                        case 'M':
                        case 'N':
                        case 'O':
                        case 'P':
                        case 'Q':
                        case 'R':
                        case 'S':
                        case 'T':
                        case 'U':
                        case 'V':
                        case 'W':
                        case 'X':
                        case 'Y':
                        case 'Z':
                            break;
                        default:
                            switch (LA) {
                                case 'a':
                                case 'b':
                                case 'c':
                                case 'd':
                                case 'e':
                                case 'f':
                                case 'g':
                                case 'h':
                                case 'i':
                                case 'j':
                                case 'k':
                                case 'l':
                                case 'm':
                                case 'n':
                                case 'o':
                                case 'p':
                                case 'q':
                                case 'r':
                                case 's':
                                case 't':
                                case 'u':
                                case 'v':
                                case 'w':
                                case 'x':
                                case 'y':
                                case 'z':
                                    break;
                                default:
                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                            }
                    }
            }
        }
        int i = 0;
        while (_tokenSet_11.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
            mTEXT_ARG_ELEMENT(false);
            if (_tokenSet_4.member(mo75LA(1)) && _tokenSet_12.member(mo75LA(2))) {
                mWS(false);
            } else if (!_tokenSet_12.member(mo75LA(1))) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            i++;
        }
        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    protected final void mTREE_ELEMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        String mapTreeId;
        int length = this.text.length();
        char LA = mo75LA(1);
        Token token = null;
        if (LA == '\"') {
            mSTRING(false);
        } else if (LA == '(') {
            mTREE(false);
        } else {
            if (LA != '_') {
                switch (LA) {
                    case 'A':
                    case 'B':
                    case 'C':
                    case 'D':
                    case 'E':
                    case 'F':
                    case 'G':
                    case 'H':
                    case 'I':
                    case 'J':
                    case 'K':
                    case 'L':
                    case 'M':
                    case 'N':
                    case 'O':
                    case 'P':
                    case 'Q':
                    case 'R':
                    case 'S':
                    case 'T':
                    case 'U':
                    case 'V':
                    case 'W':
                    case 'X':
                    case 'Y':
                    case 'Z':
                        break;
                    case '[':
                        mAST_CONSTRUCTOR(false);
                        break;
                    default:
                        switch (LA) {
                            case 'a':
                            case 'b':
                            case 'c':
                            case 'd':
                            case 'e':
                            case 'f':
                            case 'g':
                            case 'h':
                            case 'i':
                            case 'j':
                            case 'k':
                            case 'l':
                            case 'm':
                            case 'n':
                            case 'o':
                            case 'p':
                            case 'q':
                            case 'r':
                            case 's':
                            case 't':
                            case 'u':
                            case 'v':
                            case 'w':
                            case 'x':
                            case 'y':
                            case 'z':
                                break;
                            default:
                                if (mo75LA(1) == '#' && mo75LA(2) == '(') {
                                    int length2 = this.text.length();
                                    match('#');
                                    this.text.setLength(length2);
                                    mTREE(false);
                                    break;
                                } else if (mo75LA(1) == '#' && mo75LA(2) == '[') {
                                    int length3 = this.text.length();
                                    match('#');
                                    this.text.setLength(length3);
                                    mAST_CONSTRUCTOR(false);
                                    break;
                                } else if (mo75LA(1) == '#' && _tokenSet_13.member(mo75LA(2))) {
                                    int length4 = this.text.length();
                                    match('#');
                                    this.text.setLength(length4);
                                    boolean mID_ELEMENT = mID_ELEMENT(true);
                                    Token token2 = this._returnToken;
                                    if (!mID_ELEMENT && (mapTreeId = this.generator.mapTreeId(token2.getText(), null)) != null) {
                                        this.text.setLength(length);
                                        this.text.append(mapTreeId);
                                        break;
                                    }
                                } else if (mo75LA(1) == '#' && mo75LA(2) == '#') {
                                    match("##");
                                    if (this.currentRule != null) {
                                        String stringBuffer = new StringBuffer().append(this.currentRule.getRuleName()).append("_AST").toString();
                                        this.text.setLength(length);
                                        this.text.append(stringBuffer);
                                        break;
                                    } else {
                                        reportError("\"##\" not valid in this context");
                                        this.text.setLength(length);
                                        this.text.append("##");
                                        break;
                                    }
                                } else {
                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                }
                                break;
                        }
                }
            }
            mID_ELEMENT(false);
        }
        if (z) {
            token = makeToken(9);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0261 A[FALL_THROUGH] */
    /* JADX WARN: Removed duplicated region for block: B:123:0x026c  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x02f4  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0310  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0135  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final boolean mID_ELEMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        ActionTransInfo actionTransInfo;
        int length = this.text.length();
        boolean z2 = true;
        mID(true);
        Token token2 = this._returnToken;
        BitSet bitSet = _tokenSet_4;
        if (bitSet.member(mo75LA(1)) && _tokenSet_14.member(mo75LA(2))) {
            int length2 = this.text.length();
            mWS(false);
            this.text.setLength(length2);
        } else if (!_tokenSet_14.member(mo75LA(1))) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        char LA = mo75LA(1);
        if (LA == '(') {
            match('(');
            if (bitSet.member(mo75LA(1)) && _tokenSet_15.member(mo75LA(2)) && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                int length3 = this.text.length();
                mWS(false);
                this.text.setLength(length3);
            } else if (!_tokenSet_15.member(mo75LA(1)) || mo75LA(2) < 3 || mo75LA(2) > 255) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            char LA2 = mo75LA(1);
            if (LA2 != '\t' && LA2 != '\n' && LA2 != '\r' && LA2 != ' ') {
                if (LA2 != '_' && LA2 != '\"' && LA2 != '#') {
                    switch (LA2) {
                        case '\'':
                        case '(':
                            break;
                        case ')':
                            break;
                        default:
                            switch (LA2) {
                                default:
                                    switch (LA2) {
                                        default:
                                            switch (LA2) {
                                                case 'a':
                                                case 'b':
                                                case 'c':
                                                case 'd':
                                                case 'e':
                                                case 'f':
                                                case 'g':
                                                case 'h':
                                                case 'i':
                                                case 'j':
                                                case 'k':
                                                case 'l':
                                                case 'm':
                                                case 'n':
                                                case 'o':
                                                case 'p':
                                                case 'q':
                                                case 'r':
                                                case 's':
                                                case 't':
                                                case 'u':
                                                case 'v':
                                                case 'w':
                                                case 'x':
                                                case 'y':
                                                case 'z':
                                                    break;
                                                default:
                                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                            }
                                        case 'A':
                                        case 'B':
                                        case 'C':
                                        case 'D':
                                        case 'E':
                                        case 'F':
                                        case 'G':
                                        case 'H':
                                        case 'I':
                                        case 'J':
                                        case 'K':
                                        case 'L':
                                        case 'M':
                                        case 'N':
                                        case 'O':
                                        case 'P':
                                        case 'Q':
                                        case 'R':
                                        case 'S':
                                        case 'T':
                                        case 'U':
                                        case 'V':
                                        case 'W':
                                        case 'X':
                                        case 'Y':
                                        case 'Z':
                                        case '[':
                                            mARG(false);
                                            while (mo75LA(1) == ',') {
                                                match(',');
                                                char LA3 = mo75LA(1);
                                                if (LA3 == '\t' || LA3 == '\n' || LA3 == '\r' || LA3 == ' ') {
                                                    int length4 = this.text.length();
                                                    mWS(false);
                                                    this.text.setLength(length4);
                                                } else if (LA3 != '_' && LA3 != '\"' && LA3 != '#' && LA3 != '\'' && LA3 != '(') {
                                                    switch (LA3) {
                                                        case '0':
                                                        case '1':
                                                        case '2':
                                                        case '3':
                                                        case '4':
                                                        case '5':
                                                        case '6':
                                                        case '7':
                                                        case '8':
                                                        case '9':
                                                            continue;
                                                        default:
                                                            switch (LA3) {
                                                                case 'A':
                                                                case 'B':
                                                                case 'C':
                                                                case 'D':
                                                                case 'E':
                                                                case 'F':
                                                                case 'G':
                                                                case 'H':
                                                                case 'I':
                                                                case 'J':
                                                                case 'K':
                                                                case 'L':
                                                                case 'M':
                                                                case 'N':
                                                                case 'O':
                                                                case 'P':
                                                                case 'Q':
                                                                case 'R':
                                                                case 'S':
                                                                case 'T':
                                                                case 'U':
                                                                case 'V':
                                                                case 'W':
                                                                case 'X':
                                                                case 'Y':
                                                                case 'Z':
                                                                case '[':
                                                                    continue;
                                                                default:
                                                                    switch (LA3) {
                                                                        case 'a':
                                                                        case 'b':
                                                                        case 'c':
                                                                        case 'd':
                                                                        case 'e':
                                                                        case 'f':
                                                                        case 'g':
                                                                        case 'h':
                                                                        case 'i':
                                                                        case 'j':
                                                                        case 'k':
                                                                        case 'l':
                                                                        case 'm':
                                                                        case 'n':
                                                                        case 'o':
                                                                        case 'p':
                                                                        case 'q':
                                                                        case 'r':
                                                                        case 's':
                                                                        case 't':
                                                                        case 'u':
                                                                        case 'v':
                                                                        case 'w':
                                                                        case 'x':
                                                                        case 'y':
                                                                        case 'z':
                                                                            break;
                                                                        default:
                                                                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                                                    }
                                                            }
                                                    }
                                                }
                                                mARG(false);
                                            }
                                            break;
                                    }
                                case '0':
                                case '1':
                                case '2':
                                case '3':
                                case '4':
                                case '5':
                                case '6':
                                case '7':
                                case '8':
                                case '9':
                                    break;
                            }
                    }
                }
                mARG(false);
                while (mo75LA(1) == ',') {
                }
            }
            char LA4 = mo75LA(1);
            if (LA4 == '\t' || LA4 == '\n' || LA4 == '\r' || LA4 == ' ') {
                int length5 = this.text.length();
                mWS(false);
                this.text.setLength(length5);
            } else if (LA4 != ')') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            match(')');
        } else if (LA == '.') {
            match('.');
            mID_ELEMENT(false);
        } else if (LA == '[') {
            int i = 0;
            while (mo75LA(1) == '[') {
                match('[');
                char LA5 = mo75LA(1);
                if (LA5 != '\t' && LA5 != '\n' && LA5 != '\r' && LA5 != ' ') {
                    if (LA5 != '_' && LA5 != '\"' && LA5 != '#' && LA5 != '\'' && LA5 != '(') {
                        switch (LA5) {
                            case '0':
                            case '1':
                            case '2':
                            case '3':
                            case '4':
                            case '5':
                            case '6':
                            case '7':
                            case '8':
                            case '9':
                                break;
                            default:
                                switch (LA5) {
                                    case 'A':
                                    case 'B':
                                    case 'C':
                                    case 'D':
                                    case 'E':
                                    case 'F':
                                    case 'G':
                                    case 'H':
                                    case 'I':
                                    case 'J':
                                    case 'K':
                                    case 'L':
                                    case 'M':
                                    case 'N':
                                    case 'O':
                                    case 'P':
                                    case 'Q':
                                    case 'R':
                                    case 'S':
                                    case 'T':
                                    case 'U':
                                    case 'V':
                                    case 'W':
                                    case 'X':
                                    case 'Y':
                                    case 'Z':
                                    case '[':
                                        break;
                                    default:
                                        switch (LA5) {
                                            case 'a':
                                            case 'b':
                                            case 'c':
                                            case 'd':
                                            case 'e':
                                            case 'f':
                                            case 'g':
                                            case 'h':
                                            case 'i':
                                            case 'j':
                                            case 'k':
                                            case 'l':
                                            case 'm':
                                            case 'n':
                                            case 'o':
                                            case 'p':
                                            case 'q':
                                            case 'r':
                                            case 's':
                                            case 't':
                                            case 'u':
                                            case 'v':
                                            case 'w':
                                            case 'x':
                                            case 'y':
                                            case 'z':
                                                break;
                                            default:
                                                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                        }
                                        while (mo75LA(1) == '[') {
                                        }
                                        break;
                                }
                        }
                    }
                } else {
                    int length6 = this.text.length();
                    mWS(false);
                    this.text.setLength(length6);
                }
                mARG(false);
                char LA6 = mo75LA(1);
                if (LA6 == '\t' || LA6 == '\n' || LA6 == '\r' || LA6 == ' ') {
                    int length7 = this.text.length();
                    mWS(false);
                    this.text.setLength(length7);
                } else if (LA6 != ']') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                match(']');
                i++;
            }
            if (i < 1) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
        } else if (mo75LA(1) == '-' && mo75LA(2) == '>' && _tokenSet_13.member(mo75LA(3))) {
            match("->");
            mID_ELEMENT(false);
        } else {
            BitSet bitSet2 = _tokenSet_16;
            if (bitSet2.member(mo75LA(1))) {
                String mapTreeId = this.generator.mapTreeId(token2.getText(), this.transInfo);
                if (mapTreeId != null) {
                    this.text.setLength(length);
                    this.text.append(mapTreeId);
                }
                if (_tokenSet_17.member(mo75LA(1)) && bitSet2.member(mo75LA(2)) && (actionTransInfo = this.transInfo) != null && actionTransInfo.refRuleRoot != null) {
                    char LA7 = mo75LA(1);
                    if (LA7 == '\t' || LA7 == '\n' || LA7 == '\r' || LA7 == ' ') {
                        mWS(false);
                    } else if (LA7 != '=') {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    mVAR_ASSIGN(false);
                } else if (!_tokenSet_18.member(mo75LA(1))) {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                if (z) {
                    token = null;
                } else {
                    token = makeToken(12);
                    token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
                }
                this._returnToken = token;
                return z2;
            }
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        z2 = false;
        if (z) {
        }
        this._returnToken = token;
        return z2;
    }

    protected final void mAST_CTOR_ELEMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        if (mo75LA(1) == '\"' && mo75LA(2) >= 3 && mo75LA(2) <= 255 && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
            mSTRING(false);
        } else if (_tokenSet_19.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
            mTREE_ELEMENT(false);
        } else if (mo75LA(1) >= '0' && mo75LA(1) <= '9') {
            mINT(false);
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(11);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mINT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (mo75LA(1) >= '0' && mo75LA(1) <= '9') {
            mDIGIT(false);
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(26);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:82:0x015c, code lost:
    
        r2 = makeToken(16);
        r2.setText(new java.lang.String(r16.text.getBuffer(), r1, r16.text.length() - r1));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mARG(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        char LA = mo75LA(1);
        char c = 255;
        if (LA == '\'') {
            mCHAR(false);
        } else {
            switch (LA) {
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                    mINT_OR_FLOAT(false);
                    break;
                default:
                    if (_tokenSet_19.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255 && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                        mTREE_ELEMENT(false);
                        break;
                    } else if (mo75LA(1) == '\"' && mo75LA(2) >= 3 && mo75LA(2) <= 255 && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                        mSTRING(false);
                        break;
                    } else {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    break;
            }
        }
        for (int i = 2; _tokenSet_20.member(mo75LA(1)) && _tokenSet_21.member(mo75LA(i)) && mo75LA(3) >= 3 && mo75LA(3) <= c; i = 2) {
            char LA2 = mo75LA(1);
            if (LA2 == '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
                mWS(false);
            } else if (LA2 != '-' && LA2 != '/' && LA2 != '*' && LA2 != '+') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            char LA3 = mo75LA(1);
            if (LA3 == '*') {
                match('*');
            } else if (LA3 == '+') {
                match('+');
            } else if (LA3 == '-') {
                match('-');
            } else if (LA3 == '/') {
                match('/');
            } else {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            char LA4 = mo75LA(1);
            if (LA4 == '\t' || LA4 == '\n' || LA4 == '\r' || LA4 == ' ') {
                mWS(false);
            } else if (LA4 != '_' && LA4 != '\"' && LA4 != '#' && LA4 != '\'' && LA4 != '(') {
                switch (LA4) {
                    case '0':
                    case '1':
                    case '2':
                    case '3':
                    case '4':
                    case '5':
                    case '6':
                    case '7':
                    case '8':
                    case '9':
                        continue;
                    default:
                        switch (LA4) {
                            case 'A':
                            case 'B':
                            case 'C':
                            case 'D':
                            case 'E':
                            case 'F':
                            case 'G':
                            case 'H':
                            case 'I':
                            case 'J':
                            case 'K':
                            case 'L':
                            case 'M':
                            case 'N':
                            case 'O':
                            case 'P':
                            case 'Q':
                            case 'R':
                            case 'S':
                            case 'T':
                            case 'U':
                            case 'V':
                            case 'W':
                            case 'X':
                            case 'Y':
                            case 'Z':
                            case '[':
                                continue;
                            default:
                                switch (LA4) {
                                    case 'a':
                                    case 'b':
                                    case 'c':
                                    case 'd':
                                    case 'e':
                                    case 'f':
                                    case 'g':
                                    case 'h':
                                    case 'i':
                                    case 'j':
                                    case 'k':
                                    case 'l':
                                    case 'm':
                                    case 'n':
                                    case 'o':
                                    case 'p':
                                    case 'q':
                                    case 'r':
                                    case 's':
                                    case 't':
                                    case 'u':
                                    case 'v':
                                    case 'w':
                                    case 'x':
                                    case 'y':
                                    case 'z':
                                        break;
                                    default:
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                }
                        }
                }
            }
            mARG(false);
            c = 255;
        }
        Token token = null;
        this._returnToken = token;
    }

    protected final void mTEXT_ARG_ELEMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        char LA = mo75LA(1);
        if (LA == '\"') {
            mSTRING(false);
        } else if (LA == '$') {
            mTEXT_ITEM(false);
        } else if (LA == '\'') {
            mCHAR(false);
        } else if (LA != '+') {
            if (LA != '_') {
                switch (LA) {
                    case '0':
                    case '1':
                    case '2':
                    case '3':
                    case '4':
                    case '5':
                    case '6':
                    case '7':
                    case '8':
                    case '9':
                        mINT_OR_FLOAT(false);
                        break;
                    default:
                        switch (LA) {
                            default:
                                switch (LA) {
                                    case 'a':
                                    case 'b':
                                    case 'c':
                                    case 'd':
                                    case 'e':
                                    case 'f':
                                    case 'g':
                                    case 'h':
                                    case 'i':
                                    case 'j':
                                    case 'k':
                                    case 'l':
                                    case 'm':
                                    case 'n':
                                    case 'o':
                                    case 'p':
                                    case 'q':
                                    case 'r':
                                    case 's':
                                    case 't':
                                    case 'u':
                                    case 'v':
                                    case 'w':
                                    case 'x':
                                    case 'y':
                                    case 'z':
                                        break;
                                    default:
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                }
                            case 'A':
                            case 'B':
                            case 'C':
                            case 'D':
                            case 'E':
                            case 'F':
                            case 'G':
                            case 'H':
                            case 'I':
                            case 'J':
                            case 'K':
                            case 'L':
                            case 'M':
                            case 'N':
                            case 'O':
                            case 'P':
                            case 'Q':
                            case 'R':
                            case 'S':
                            case 'T':
                            case 'U':
                            case 'V':
                            case 'W':
                            case 'X':
                            case 'Y':
                            case 'Z':
                                mTEXT_ARG_ID_ELEMENT(false);
                                break;
                        }
                }
            }
            mTEXT_ARG_ID_ELEMENT(false);
        } else {
            match('+');
        }
        if (z) {
            token = makeToken(14);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mTEXT_ARG_ID_ELEMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        mID(true);
        Token token2 = this._returnToken;
        BitSet bitSet = _tokenSet_4;
        if (bitSet.member(mo75LA(1)) && _tokenSet_22.member(mo75LA(2))) {
            int length2 = this.text.length();
            mWS(false);
            this.text.setLength(length2);
        } else if (!_tokenSet_22.member(mo75LA(1))) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        char LA = mo75LA(1);
        if (LA != '\t' && LA != '\n' && LA != '\r' && LA != ' ' && LA != '\"' && LA != '$' && LA != ']' && LA != '_') {
            switch (LA) {
                case '\'':
                case ')':
                    break;
                case '(':
                    match('(');
                    if (bitSet.member(mo75LA(1)) && _tokenSet_23.member(mo75LA(2)) && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                        int length3 = this.text.length();
                        mWS(false);
                        this.text.setLength(length3);
                    } else if (!_tokenSet_23.member(mo75LA(1)) || mo75LA(2) < 3 || mo75LA(2) > 255) {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    while (_tokenSet_24.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255 && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                        mTEXT_ARG(false);
                        while (mo75LA(1) == ',') {
                            match(',');
                            mTEXT_ARG(false);
                        }
                    }
                    char LA2 = mo75LA(1);
                    if (LA2 == '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
                        int length4 = this.text.length();
                        mWS(false);
                        this.text.setLength(length4);
                    } else if (LA2 != ')') {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    match(')');
                    break;
                default:
                    switch (LA) {
                        case '+':
                        case ',':
                            break;
                        case '-':
                            match("->");
                            mTEXT_ARG_ID_ELEMENT(false);
                            break;
                        case '.':
                            match('.');
                            mTEXT_ARG_ID_ELEMENT(false);
                            break;
                        default:
                            switch (LA) {
                                case '0':
                                case '1':
                                case '2':
                                case '3':
                                case '4':
                                case '5':
                                case '6':
                                case '7':
                                case '8':
                                case '9':
                                    break;
                                default:
                                    switch (LA) {
                                        case 'A':
                                        case 'B':
                                        case 'C':
                                        case 'D':
                                        case 'E':
                                        case 'F':
                                        case 'G':
                                        case 'H':
                                        case 'I':
                                        case 'J':
                                        case 'K':
                                        case 'L':
                                        case 'M':
                                        case 'N':
                                        case 'O':
                                        case 'P':
                                        case 'Q':
                                        case 'R':
                                        case 'S':
                                        case 'T':
                                        case 'U':
                                        case 'V':
                                        case 'W':
                                        case 'X':
                                        case 'Y':
                                        case 'Z':
                                            break;
                                        case '[':
                                            int i = 0;
                                            while (mo75LA(1) == '[') {
                                                match('[');
                                                if (_tokenSet_4.member(mo75LA(1)) && _tokenSet_24.member(mo75LA(2)) && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                                                    int length5 = this.text.length();
                                                    mWS(false);
                                                    this.text.setLength(length5);
                                                } else if (!_tokenSet_24.member(mo75LA(1)) || mo75LA(2) < 3 || mo75LA(2) > 255 || mo75LA(3) < 3 || mo75LA(3) > 255) {
                                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                                }
                                                mTEXT_ARG(false);
                                                char LA3 = mo75LA(1);
                                                if (LA3 == '\t' || LA3 == '\n' || LA3 == '\r' || LA3 == ' ') {
                                                    int length6 = this.text.length();
                                                    mWS(false);
                                                    this.text.setLength(length6);
                                                } else if (LA3 != ']') {
                                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                                }
                                                match(']');
                                                i++;
                                            }
                                            if (i < 1) {
                                                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                            }
                                            break;
                                        default:
                                            switch (LA) {
                                                case 'a':
                                                case 'b':
                                                case 'c':
                                                case 'd':
                                                case 'e':
                                                case 'f':
                                                case 'g':
                                                case 'h':
                                                case 'i':
                                                case 'j':
                                                case 'k':
                                                case 'l':
                                                case 'm':
                                                case 'n':
                                                case 'o':
                                                case 'p':
                                                case 'q':
                                                case 'r':
                                                case 's':
                                                case 't':
                                                case 'u':
                                                case 'v':
                                                case 'w':
                                                case 'x':
                                                case 'y':
                                                case 'z':
                                                    break;
                                                default:
                                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                            }
                                    }
                            }
                    }
            }
        }
        if (z) {
            token = makeToken(15);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:12:0x0034, code lost:
    
        if (mo75LA(1) != 'L') goto L16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0040, code lost:
    
        if (antlr.actions.csharp.ActionLexer._tokenSet_26.member(mo75LA(2)) == false) goto L16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0042, code lost:
    
        match('L');
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0091, code lost:
    
        if (r10 == false) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0093, code lost:
    
        r10 = makeToken(27);
        r10.setText(new java.lang.String(r9.text.getBuffer(), r0, r9.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x00b0, code lost:
    
        r9._returnToken = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x00b2, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x00af, code lost:
    
        r10 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x004c, code lost:
    
        if (mo75LA(1) != 'l') goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0058, code lost:
    
        if (antlr.actions.csharp.ActionLexer._tokenSet_26.member(mo75LA(2)) == false) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x005a, code lost:
    
        match('l');
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0064, code lost:
    
        if (mo75LA(1) != '.') goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0066, code lost:
    
        match('.');
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x006d, code lost:
    
        if (mo75LA(1) < '0') goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0073, code lost:
    
        if (mo75LA(1) > '9') goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x007f, code lost:
    
        if (antlr.actions.csharp.ActionLexer._tokenSet_26.member(mo75LA(2)) == false) goto L47;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x0081, code lost:
    
        mDIGIT(false);
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x008f, code lost:
    
        if (antlr.actions.csharp.ActionLexer._tokenSet_26.member(mo75LA(1)) == false) goto L38;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00c8, code lost:
    
        throw new antlr.NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mINT_OR_FLOAT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        int i = 0;
        while (mo75LA(1) >= '0' && mo75LA(1) <= '9' && _tokenSet_25.member(mo75LA(2))) {
            mDIGIT(false);
            i++;
        }
        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
    }

    protected final void mSL_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("//");
        while (mo75LA(1) != '\n' && mo75LA(1) != '\r' && mo75LA(1) >= 3 && mo75LA(1) <= 255 && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
            matchNot((char) 65535);
        }
        if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
            match(HTTP.CRLF);
        } else if (mo75LA(1) == '\n') {
            match('\n');
        } else if (mo75LA(1) == '\r') {
            match('\r');
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        newline();
        if (z) {
            token = makeToken(20);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mML_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("/*");
        while (true) {
            if (mo75LA(1) == '*' && mo75LA(2) == '/') {
                break;
            }
            if (mo75LA(1) == '\r' && mo75LA(2) == '\n' && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                match('\r');
                match('\n');
                newline();
            } else if (mo75LA(1) == '\r' && mo75LA(2) >= 3 && mo75LA(2) <= 255 && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                match('\r');
                newline();
            } else if (mo75LA(1) == '\n' && mo75LA(2) >= 3 && mo75LA(2) <= 255 && mo75LA(3) >= 3 && mo75LA(3) <= 255) {
                match('\n');
                newline();
            } else if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255 || mo75LA(3) < 3 || mo75LA(3) > 255) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        match("*/");
        if (z) {
            token = makeToken(21);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mESC(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('\\');
        char LA = mo75LA(1);
        if (LA == '\"') {
            match(Typography.quote);
        } else if (LA == '\'') {
            match('\'');
        } else if (LA == '\\') {
            match('\\');
        } else if (LA == 'b') {
            match('b');
        } else if (LA == 'f') {
            match('f');
        } else if (LA == 'n') {
            match('n');
        } else if (LA == 'r') {
            match('r');
        } else if (LA == 't') {
            match('t');
        } else {
            switch (LA) {
                case '0':
                case '1':
                case '2':
                case '3':
                    matchRange('0', '3');
                    if (mo75LA(1) >= '0' && mo75LA(1) <= '9' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                        mDIGIT(false);
                        if (mo75LA(1) >= '0' && mo75LA(1) <= '9' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                            mDIGIT(false);
                            break;
                        } else if (mo75LA(1) < 3 || mo75LA(1) > 255) {
                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                        }
                    } else if (mo75LA(1) < 3 || mo75LA(1) > 255) {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    break;
                case '4':
                case '5':
                case '6':
                case '7':
                    matchRange('4', '7');
                    if (mo75LA(1) >= '0' && mo75LA(1) <= '9' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                        mDIGIT(false);
                        break;
                    } else if (mo75LA(1) < 3 || mo75LA(1) > 255) {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    break;
                default:
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
        }
        if (z) {
            token = makeToken(24);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mDIGIT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        matchRange('0', '9');
        if (z) {
            token = makeToken(25);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    private static final long[] mk_tokenSet_0() {
        long[] jArr = new long[8];
        jArr[0] = -103079215112L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_1() {
        long[] jArr = new long[8];
        jArr[0] = -145135534866440L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_2() {
        long[] jArr = new long[8];
        jArr[0] = -141407503262728L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_3() {
        return new long[]{4294977024L, 576460745995190270L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_4() {
        return new long[]{4294977024L, 0, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_5() {
        return new long[]{1103806604800L, 0, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_6() {
        return new long[]{287959436729787904L, 576460745995190270L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_7() {
        long[] jArr = new long[8];
        jArr[0] = -17179869192L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_8() {
        long[] jArr = new long[8];
        jArr[0] = -549755813896L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_9() {
        return new long[]{287948901175001088L, 576460745995190270L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_10() {
        return new long[]{287950056521213440L, 576460746129407998L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_11() {
        return new long[]{287958332923183104L, 576460745995190270L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_12() {
        return new long[]{287978128427460096L, 576460746532061182L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_13() {
        return new long[]{0, 576460745995190270L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_14() {
        return new long[]{2306123388973753856L, 671088640, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_15() {
        return new long[]{287952805300282880L, 576460746129407998L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_16() {
        return new long[]{2306051920717948416L, 536870912, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_17() {
        return new long[]{2305843013508670976L, 0, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_18() {
        return new long[]{208911504254464L, 536870912, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_19() {
        return new long[]{1151051235328L, 576460746129407998L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_20() {
        return new long[]{189120294954496L, 0, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_21() {
        return new long[]{288139722277004800L, 576460746129407998L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_22() {
        return new long[]{288084781055354368L, 576460746666278910L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_23() {
        return new long[]{287960536241415680L, 576460745995190270L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_24() {
        return new long[]{287958337218160128L, 576460745995190270L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_25() {
        return new long[]{288228817078593024L, 576460746532061182L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_26() {
        return new long[]{288158448334415360L, 576460746532061182L, 0, 0, 0};
    }
}
