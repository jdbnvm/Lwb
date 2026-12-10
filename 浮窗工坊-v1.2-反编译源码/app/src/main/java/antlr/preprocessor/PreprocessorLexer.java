package antlr.preprocessor;

import antlr.ANTLRHashString;
import antlr.ByteBuffer;
import antlr.CharBuffer;
import antlr.CharScanner;
import antlr.CharStreamException;
import antlr.CharStreamIOException;
import antlr.InputBuffer;
import antlr.LexerSharedInputState;
import antlr.NoViableAltForCharException;
import antlr.RecognitionException;
import antlr.Token;
import antlr.TokenStream;
import antlr.TokenStreamException;
import antlr.TokenStreamIOException;
import antlr.TokenStreamRecognitionException;
import antlr.collections.impl.BitSet;
import java.io.InputStream;
import java.io.Reader;
import java.util.Hashtable;
import kotlin.text.Typography;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;

/* loaded from: classes2.dex */
public class PreprocessorLexer extends CharScanner implements PreprocessorTokenTypes, TokenStream {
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

    public PreprocessorLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public PreprocessorLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public PreprocessorLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public PreprocessorLexer(LexerSharedInputState lexerSharedInputState) {
        super(lexerSharedInputState);
        this.caseSensitiveLiterals = true;
        setCaseSensitive(true);
        this.literals = new Hashtable();
        this.literals.put(new ANTLRHashString("public", this), new Integer(18));
        this.literals.put(new ANTLRHashString("class", this), new Integer(8));
        this.literals.put(new ANTLRHashString("throws", this), new Integer(23));
        this.literals.put(new ANTLRHashString("catch", this), new Integer(26));
        this.literals.put(new ANTLRHashString("private", this), new Integer(17));
        this.literals.put(new ANTLRHashString("extends", this), new Integer(10));
        this.literals.put(new ANTLRHashString("protected", this), new Integer(16));
        this.literals.put(new ANTLRHashString("returns", this), new Integer(21));
        this.literals.put(new ANTLRHashString("tokens", this), new Integer(4));
        this.literals.put(new ANTLRHashString("exception", this), new Integer(25));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // antlr.TokenStream
    public Token nextToken() throws TokenStreamException {
        do {
            resetText();
            try {
                try {
                    char LA = mo75LA(1);
                    if (LA != '\t' && LA != '\n' && LA != '\r') {
                        if (LA == '\'') {
                            mCHAR_LITERAL(true);
                            Token token = this._returnToken;
                        } else if (LA == ')') {
                            mRPAREN(true);
                            Token token2 = this._returnToken;
                        } else if (LA == ',') {
                            mCOMMA(true);
                            Token token3 = this._returnToken;
                        } else if (LA == '/') {
                            mCOMMENT(true);
                            Token token4 = this._returnToken;
                        } else if (LA != '=') {
                            if (LA != '_') {
                                if (LA == '}') {
                                    mRCURLY(true);
                                    Token token5 = this._returnToken;
                                } else if (LA == ':') {
                                    mRULE_BLOCK(true);
                                    Token token6 = this._returnToken;
                                } else if (LA != ';') {
                                    switch (LA) {
                                        case ' ':
                                            break;
                                        case '!':
                                            mBANG(true);
                                            Token token7 = this._returnToken;
                                            break;
                                        case '\"':
                                            mSTRING_LITERAL(true);
                                            Token token8 = this._returnToken;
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
                                                    mARG_ACTION(true);
                                                    Token token9 = this._returnToken;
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
                                                        case '{':
                                                            mACTION(true);
                                                            Token token10 = this._returnToken;
                                                            break;
                                                        default:
                                                            if (mo75LA(1) == '(' && _tokenSet_0.member(mo75LA(2))) {
                                                                mSUBRULE_BLOCK(true);
                                                                Token token11 = this._returnToken;
                                                                break;
                                                            } else if (mo75LA(1) == '(') {
                                                                mLPAREN(true);
                                                                Token token12 = this._returnToken;
                                                                break;
                                                            } else {
                                                                if (mo75LA(1) != 65535) {
                                                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                                                }
                                                                uponEOF();
                                                                this._returnToken = makeToken(1);
                                                                break;
                                                            }
                                                            break;
                                                    }
                                            }
                                    }
                                } else {
                                    mSEMI(true);
                                    Token token13 = this._returnToken;
                                }
                            }
                            mID_OR_KEYWORD(true);
                            Token token14 = this._returnToken;
                        } else {
                            mASSIGN_RHS(true);
                            Token token15 = this._returnToken;
                        }
                    }
                    mWS(true);
                    Token token16 = this._returnToken;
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
        this._returnToken.setType(testLiteralsTable(this._returnToken.getType()));
        return this._returnToken;
    }

    public final void mRULE_BLOCK(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(':');
        if (_tokenSet_1.member(mo75LA(1)) && _tokenSet_2.member(mo75LA(2))) {
            int length2 = this.text.length();
            mWS(false);
            this.text.setLength(length2);
        } else if (!_tokenSet_2.member(mo75LA(1))) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        mALT(false);
        char LA = mo75LA(1);
        if (LA == '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
            int length3 = this.text.length();
            mWS(false);
            this.text.setLength(length3);
        } else if (LA != ';' && LA != '|') {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        while (mo75LA(1) == '|') {
            match('|');
            if (_tokenSet_1.member(mo75LA(1)) && _tokenSet_2.member(mo75LA(2))) {
                int length4 = this.text.length();
                mWS(false);
                this.text.setLength(length4);
            } else if (!_tokenSet_2.member(mo75LA(1))) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            mALT(false);
            char LA2 = mo75LA(1);
            if (LA2 == '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
                int length5 = this.text.length();
                mWS(false);
                this.text.setLength(length5);
            } else if (LA2 != ';' && LA2 != '|') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
        }
        match(';');
        if (z) {
            token = makeToken(22);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mWS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        int i = 0;
        while (true) {
            if (mo75LA(1) == ' ') {
                match(' ');
            } else if (mo75LA(1) == '\t') {
                match('\t');
            } else if (mo75LA(1) != '\n' && mo75LA(1) != '\r') {
                break;
            } else {
                mNEWLINE(false);
            }
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        this._returnToken = null;
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x002a, code lost:
    
        r5 = makeToken(27);
        r5.setText(new java.lang.String(r4.text.getBuffer(), r0, r4.text.length() - r0));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mALT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        while (_tokenSet_3.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
            mELEMENT(false);
        }
        Token token = null;
        this._returnToken = token;
    }

    public final void mSUBRULE_BLOCK(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('(');
        if (_tokenSet_1.member(mo75LA(1)) && _tokenSet_0.member(mo75LA(2))) {
            mWS(false);
        } else if (!_tokenSet_0.member(mo75LA(1))) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        mALT(false);
        while (_tokenSet_4.member(mo75LA(1))) {
            BitSet bitSet = _tokenSet_0;
            if (!bitSet.member(mo75LA(2))) {
                break;
            }
            char LA = mo75LA(1);
            if (LA == '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
                mWS(false);
            } else if (LA != '|') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            match('|');
            if (_tokenSet_1.member(mo75LA(1)) && bitSet.member(mo75LA(2))) {
                mWS(false);
            } else if (!bitSet.member(mo75LA(1))) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            mALT(false);
        }
        char LA2 = mo75LA(1);
        if (LA2 == '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
            mWS(false);
        } else if (LA2 != ')') {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        match(')');
        if (mo75LA(1) == '=' && mo75LA(2) == '>') {
            match("=>");
        } else if (mo75LA(1) == '*') {
            match('*');
        } else if (mo75LA(1) == '+') {
            match('+');
        } else if (mo75LA(1) == '?') {
            match('?');
        }
        if (z) {
            token = makeToken(6);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mELEMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        char LA = mo75LA(1);
        if (LA == '\n' || LA == '\r') {
            mNEWLINE(false);
        } else if (LA == '\"') {
            mSTRING_LITERAL(false);
        } else if (LA == '/') {
            mCOMMENT(false);
        } else if (LA == '{') {
            mACTION(false);
        } else if (LA == '\'') {
            mCHAR_LITERAL(false);
        } else if (LA == '(') {
            mSUBRULE_BLOCK(false);
        } else {
            BitSet bitSet = _tokenSet_5;
            if (bitSet.member(mo75LA(1))) {
                match(bitSet);
            } else {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
        }
        if (z) {
            token = makeToken(28);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mCOMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        if (mo75LA(1) == '/' && mo75LA(2) == '/') {
            mSL_COMMENT(false);
        } else if (mo75LA(1) == '/' && mo75LA(2) == '*') {
            mML_COMMENT(false);
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        this._returnToken = null;
    }

    public final void mACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('{');
        while (mo75LA(1) != '}') {
            if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mNEWLINE(false);
            } else if (mo75LA(1) == '{' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mACTION(false);
            } else if (mo75LA(1) == '\'' && _tokenSet_6.member(mo75LA(2))) {
                mCHAR_LITERAL(false);
            } else if (mo75LA(1) == '/' && (mo75LA(2) == '*' || mo75LA(2) == '/')) {
                mCOMMENT(false);
            } else if (mo75LA(1) == '\"' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mSTRING_LITERAL(false);
            } else if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        match('}');
        if (z) {
            token = makeToken(7);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mSTRING_LITERAL(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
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
            token = makeToken(39);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mCHAR_LITERAL(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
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
            token = makeToken(38);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mNEWLINE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
            match('\r');
            match('\n');
            newline();
        } else if (mo75LA(1) == '\r') {
            match('\r');
            newline();
        } else if (mo75LA(1) == '\n') {
            match('\n');
            newline();
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(34);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mBANG(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('!');
        if (z) {
            token = makeToken(19);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mSEMI(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(';');
        if (z) {
            token = makeToken(11);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mCOMMA(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(',');
        if (z) {
            token = makeToken(24);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mRCURLY(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('}');
        if (z) {
            token = makeToken(15);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mLPAREN(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('(');
        if (z) {
            token = makeToken(29);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mRPAREN(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(')');
        if (z) {
            token = makeToken(30);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mID_OR_KEYWORD(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        mID(true);
        Token token2 = this._returnToken;
        int type = token2.getType();
        BitSet bitSet = _tokenSet_9;
        if (bitSet.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255 && token2.getText().equals("header")) {
            if (_tokenSet_1.member(mo75LA(1)) && bitSet.member(mo75LA(2))) {
                mWS(false);
            } else if (!bitSet.member(mo75LA(1)) || mo75LA(2) < 3 || mo75LA(2) > 255) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            char LA = mo75LA(1);
            if (LA != '\t' && LA != '\n' && LA != '\r' && LA != ' ') {
                if (LA == '\"') {
                    mSTRING_LITERAL(false);
                } else if (LA != '/' && LA != '{') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
            }
            while (true) {
                char LA2 = mo75LA(1);
                if (LA2 == '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
                    mWS(false);
                } else if (LA2 != '/') {
                    break;
                } else {
                    mCOMMENT(false);
                }
            }
            mACTION(false);
            type = 5;
        } else {
            BitSet bitSet2 = _tokenSet_10;
            if (bitSet2.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255 && token2.getText().equals("tokens")) {
                while (true) {
                    char LA3 = mo75LA(1);
                    if (LA3 == '\t' || LA3 == '\n' || LA3 == '\r' || LA3 == ' ') {
                        mWS(false);
                    } else if (LA3 != '/') {
                        break;
                    } else {
                        mCOMMENT(false);
                    }
                }
                mCURLY_BLOCK_SCARF(false);
                type = 12;
            } else if (bitSet2.member(mo75LA(1)) && token2.getText().equals("options")) {
                while (true) {
                    char LA4 = mo75LA(1);
                    if (LA4 == '\t' || LA4 == '\n' || LA4 == '\r' || LA4 == ' ') {
                        mWS(false);
                    } else if (LA4 != '/') {
                        break;
                    } else {
                        mCOMMENT(false);
                    }
                }
                match('{');
                type = 13;
            }
        }
        if (!z || type == -1) {
            token = null;
        } else {
            token = makeToken(type);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x0042, code lost:
    
        switch(r2) {
            case 65: goto L26;
            case 66: goto L26;
            case 67: goto L26;
            case 68: goto L26;
            case 69: goto L26;
            case 70: goto L26;
            case 71: goto L26;
            case 72: goto L26;
            case 73: goto L26;
            case 74: goto L26;
            case 75: goto L26;
            case 76: goto L26;
            case 77: goto L26;
            case 78: goto L26;
            case 79: goto L26;
            case 80: goto L26;
            case 81: goto L26;
            case 82: goto L26;
            case 83: goto L26;
            case 84: goto L26;
            case 85: goto L26;
            case 86: goto L26;
            case 87: goto L26;
            case 88: goto L26;
            case 89: goto L26;
            case 90: goto L26;
            default: goto L30;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0087, code lost:
    
        matchRange('A', 'Z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0045, code lost:
    
        switch(r2) {
            case 97: goto L22;
            case 98: goto L22;
            case 99: goto L22;
            case 100: goto L22;
            case 101: goto L22;
            case 102: goto L22;
            case 103: goto L22;
            case 104: goto L22;
            case 105: goto L22;
            case 106: goto L22;
            case 107: goto L22;
            case 108: goto L22;
            case 109: goto L22;
            case 110: goto L22;
            case 111: goto L22;
            case 112: goto L22;
            case 113: goto L22;
            case 114: goto L22;
            case 115: goto L22;
            case 116: goto L22;
            case 117: goto L22;
            case 118: goto L22;
            case 119: goto L22;
            case 120: goto L22;
            case 121: goto L22;
            case 122: goto L22;
            default: goto L27;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0083, code lost:
    
        matchRange('a', 'z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0048, code lost:
    
        r1 = testLiteralsTable(new java.lang.String(r9.text.getBuffer(), r0, r9.text.length() - r0), 9);
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0060, code lost:
    
        if (r10 == false) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0063, code lost:
    
        if (r1 == (-1)) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0065, code lost:
    
        r10 = makeToken(r1);
        r10.setText(new java.lang.String(r9.text.getBuffer(), r0, r9.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0080, code lost:
    
        r9._returnToken = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x0082, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x007f, code lost:
    
        r10 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mID(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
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
        while (true) {
            char LA = mo75LA(1);
            if (LA == '_') {
                match('_');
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
                        matchRange('0', '9');
                        break;
                }
            }
        }
    }

    protected final void mCURLY_BLOCK_SCARF(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('{');
        while (mo75LA(1) != '}') {
            if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mNEWLINE(false);
            } else if (mo75LA(1) == '\"' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mSTRING_LITERAL(false);
            } else if (mo75LA(1) == '\'' && _tokenSet_6.member(mo75LA(2))) {
                mCHAR_LITERAL(false);
            } else if (mo75LA(1) == '/' && (mo75LA(2) == '*' || mo75LA(2) == '/')) {
                mCOMMENT(false);
            } else if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        match('}');
        if (z) {
            token = makeToken(32);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mASSIGN_RHS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match('=');
        this.text.setLength(length2);
        while (mo75LA(1) != ';') {
            if (mo75LA(1) == '\"' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mSTRING_LITERAL(false);
            } else if (mo75LA(1) == '\'' && _tokenSet_6.member(mo75LA(2))) {
                mCHAR_LITERAL(false);
            } else if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mNEWLINE(false);
            } else if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        match(';');
        if (z) {
            token = makeToken(14);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mSL_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("//");
        while (mo75LA(1) != '\n' && mo75LA(1) != '\r' && mo75LA(1) >= 3 && mo75LA(1) <= 255 && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
            matchNot((char) 65535);
        }
        mNEWLINE(false);
        if (z) {
            token = makeToken(36);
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
            if (mo75LA(1) != '*' || mo75LA(2) != '/') {
                if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                    mNEWLINE(false);
                } else if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255) {
                    break;
                } else {
                    matchNot((char) 65535);
                }
            } else {
                break;
            }
        }
        match("*/");
        if (z) {
            token = makeToken(37);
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
        } else if (LA == 'f') {
            match('f');
        } else if (LA == 'n') {
            match('n');
        } else if (LA == 'r') {
            match('r');
        } else if (LA == 'w') {
            match('w');
        } else if (LA == 'a') {
            match('a');
        } else if (LA == 'b') {
            match('b');
        } else if (LA == 't') {
            match('t');
        } else if (LA != 'u') {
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
        } else {
            match('u');
            mXDIGIT(false);
            mXDIGIT(false);
            mXDIGIT(false);
            mXDIGIT(false);
        }
        if (z) {
            token = makeToken(40);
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
            token = makeToken(41);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mXDIGIT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        char LA = mo75LA(1);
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
                        matchRange('A', 'F');
                        break;
                    default:
                        switch (LA) {
                            case 'a':
                            case 'b':
                            case 'c':
                            case 'd':
                            case 'e':
                            case 'f':
                                matchRange('a', 'f');
                                break;
                            default:
                                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                        }
                }
        }
        if (z) {
            token = makeToken(42);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mARG_ACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('[');
        while (mo75LA(1) != ']') {
            if (mo75LA(1) == '[' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mARG_ACTION(false);
            } else if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mNEWLINE(false);
            } else if (mo75LA(1) == '\'' && _tokenSet_6.member(mo75LA(2))) {
                mCHAR_LITERAL(false);
            } else if (mo75LA(1) == '\"' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mSTRING_LITERAL(false);
            } else if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        match(']');
        if (z) {
            token = makeToken(20);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    private static final long[] mk_tokenSet_0() {
        long[] jArr = new long[8];
        jArr[0] = -576460752303423496L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_1() {
        return new long[]{4294977024L, 0, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_2() {
        long[] jArr = new long[8];
        jArr[0] = -2199023255560L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_3() {
        long[] jArr = new long[8];
        jArr[0] = -576462951326679048L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_4() {
        return new long[]{4294977024L, LockFreeTaskQueueCore.FROZEN_MASK, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_5() {
        long[] jArr = new long[8];
        jArr[0] = -576605355262354440L;
        jArr[1] = -576460752303423489L;
        for (int i = 2; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_6() {
        long[] jArr = new long[8];
        jArr[0] = -549755813896L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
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
        return new long[]{140758963201536L, 576460752303423488L, 0, 0, 0};
    }

    private static final long[] mk_tokenSet_10() {
        return new long[]{140741783332352L, 576460752303423488L, 0, 0, 0};
    }
}
