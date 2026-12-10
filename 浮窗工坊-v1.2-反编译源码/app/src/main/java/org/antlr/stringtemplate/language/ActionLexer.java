package org.antlr.stringtemplate.language;

import androidx.core.view.InputDeviceCompat;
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
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.List;
import kotlin.text.Typography;
import org.antlr.runtime.debug.Profiler;

/* loaded from: classes3.dex */
public class ActionLexer extends CharScanner implements ActionParserTokenTypes, TokenStream {
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    public static final BitSet _tokenSet_2 = new BitSet(mk_tokenSet_2());
    public static final BitSet _tokenSet_3 = new BitSet(mk_tokenSet_3());
    public static final BitSet _tokenSet_4 = new BitSet(mk_tokenSet_4());
    public static final BitSet _tokenSet_5 = new BitSet(mk_tokenSet_5());
    public static final BitSet _tokenSet_6 = new BitSet(mk_tokenSet_6());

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
        this.caseSensitiveLiterals = true;
        setCaseSensitive(true);
        this.literals = new Hashtable();
        this.literals.put(new ANTLRHashString("super", this), new Integer(32));
        this.literals.put(new ANTLRHashString("if", this), new Integer(8));
        this.literals.put(new ANTLRHashString("first", this), new Integer(26));
        this.literals.put(new ANTLRHashString("last", this), new Integer(28));
        this.literals.put(new ANTLRHashString("rest", this), new Integer(27));
        this.literals.put(new ANTLRHashString("trunc", this), new Integer(31));
        this.literals.put(new ANTLRHashString("strip", this), new Integer(30));
        this.literals.put(new ANTLRHashString("length", this), new Integer(29));
        this.literals.put(new ANTLRHashString("elseif", this), new Integer(18));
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
                        if (LA == '=') {
                            mASSIGN(true);
                            Token token = this._returnToken;
                        } else if (LA != ']') {
                            if (LA != '_') {
                                if (LA == '(') {
                                    mLPAREN(true);
                                    Token token2 = this._returnToken;
                                } else if (LA == ')') {
                                    mRPAREN(true);
                                    Token token3 = this._returnToken;
                                } else if (LA == '+') {
                                    mPLUS(true);
                                    Token token4 = this._returnToken;
                                } else if (LA == ',') {
                                    mCOMMA(true);
                                    Token token5 = this._returnToken;
                                } else {
                                    switch (LA) {
                                        case ' ':
                                            break;
                                        case '!':
                                            mNOT(true);
                                            Token token6 = this._returnToken;
                                            break;
                                        case '\"':
                                            mSTRING(true);
                                            Token token7 = this._returnToken;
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
                                                    mINT(true);
                                                    Token token8 = this._returnToken;
                                                    break;
                                                case ':':
                                                    mCOLON(true);
                                                    Token token9 = this._returnToken;
                                                    break;
                                                case ';':
                                                    mSEMI(true);
                                                    Token token10 = this._returnToken;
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
                                                            mLBRACK(true);
                                                            Token token11 = this._returnToken;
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
                                                                    mANONYMOUS_TEMPLATE(true);
                                                                    Token token12 = this._returnToken;
                                                                    break;
                                                                default:
                                                                    if (mo75LA(1) == '.' && mo75LA(2) == '.') {
                                                                        mDOTDOTDOT(true);
                                                                        Token token13 = this._returnToken;
                                                                        break;
                                                                    } else if (mo75LA(1) == '.') {
                                                                        mDOT(true);
                                                                        Token token14 = this._returnToken;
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
                                    }
                                }
                            }
                            mID(true);
                            Token token15 = this._returnToken;
                        } else {
                            mRBRACK(true);
                            Token token16 = this._returnToken;
                        }
                    }
                    mWS(true);
                    Token token17 = this._returnToken;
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

    /* JADX WARN: Code restructure failed: missing block: B:23:0x0042, code lost:
    
        switch(r2) {
            case 65: goto L27;
            case 66: goto L27;
            case 67: goto L27;
            case 68: goto L27;
            case 69: goto L27;
            case 70: goto L27;
            case 71: goto L27;
            case 72: goto L27;
            case 73: goto L27;
            case 74: goto L27;
            case 75: goto L27;
            case 76: goto L27;
            case 77: goto L27;
            case 78: goto L27;
            case 79: goto L27;
            case 80: goto L27;
            case 81: goto L27;
            case 82: goto L27;
            case 83: goto L27;
            case 84: goto L27;
            case 85: goto L27;
            case 86: goto L27;
            case 87: goto L27;
            case 88: goto L27;
            case 89: goto L27;
            case 90: goto L27;
            default: goto L32;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0075, code lost:
    
        matchRange('A', 'Z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0045, code lost:
    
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
            default: goto L28;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0071, code lost:
    
        matchRange('a', 'z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0048, code lost:
    
        r1 = testLiteralsTable(20);
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x004e, code lost:
    
        if (r10 == false) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x0051, code lost:
    
        if (r1 == (-1)) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x0053, code lost:
    
        r10 = makeToken(r1);
        r10.setText(new java.lang.String(r9.text.getBuffer(), r0, r9.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x006e, code lost:
    
        r9._returnToken = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0070, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x006d, code lost:
    
        r10 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void mID(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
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
                    case '/':
                        match('/');
                        break;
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

    public final void mINT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (mo75LA(1) >= '0' && mo75LA(1) <= '9') {
            matchRange('0', '9');
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(35);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mSTRING(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match(Typography.quote);
        this.text.setLength(length2);
        while (true) {
            if (mo75LA(1) == '\\') {
                mESC_CHAR(false, true);
            } else if (!_tokenSet_0.member(mo75LA(1))) {
                break;
            } else {
                matchNot(Typography.quote);
            }
        }
        int length3 = this.text.length();
        match(Typography.quote);
        this.text.setLength(length3);
        if (z) {
            token = makeToken(34);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mESC_CHAR(boolean z, boolean z2) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('\\');
        if (mo75LA(1) == 'n' && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
            match('n');
            if (this.inputState.guessing == 0 && z2) {
                this.text.setLength(length);
                this.text.append("\n");
            }
        } else if (mo75LA(1) == 'r' && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
            match('r');
            if (this.inputState.guessing == 0 && z2) {
                this.text.setLength(length);
                this.text.append("\r");
            }
        } else if (mo75LA(1) == 't' && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
            match('t');
            if (this.inputState.guessing == 0 && z2) {
                this.text.setLength(length);
                this.text.append(Profiler.DATA_SEP);
            }
        } else if (mo75LA(1) == 'b' && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
            match('b');
            if (this.inputState.guessing == 0 && z2) {
                this.text.setLength(length);
                this.text.append("\b");
            }
        } else if (mo75LA(1) == 'f' && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
            match('f');
            if (this.inputState.guessing == 0 && z2) {
                this.text.setLength(length);
                this.text.append("\f");
            }
        } else if (mo75LA(1) >= 3 && mo75LA(1) <= 65534 && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
            char LA = mo75LA(1);
            matchNot((char) 65535);
            if (this.inputState.guessing == 0 && z2) {
                this.text.setLength(length);
                this.text.append(String.valueOf(LA));
            }
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(41);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Removed duplicated region for block: B:42:0x012f A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x012b A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void mANONYMOUS_TEMPLATE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        boolean z2;
        StringTemplateToken stringTemplateToken;
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match('{');
        this.text.setLength(length2);
        if (_tokenSet_1.member(mo75LA(1)) && _tokenSet_2.member(mo75LA(2))) {
            int mark = mark();
            this.inputState.guessing++;
            try {
                mTEMPLATE_ARGS(false);
                z2 = true;
            } catch (RecognitionException unused) {
                z2 = false;
            }
            rewind(mark);
            this.inputState.guessing--;
        } else {
            z2 = false;
        }
        if (z2) {
            List mTEMPLATE_ARGS = mTEMPLATE_ARGS(false);
            if (_tokenSet_3.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
                int length3 = this.text.length();
                mWS_CHAR(false);
                this.text.setLength(length3);
            } else if (mo75LA(1) < 3 || mo75LA(1) > 65534) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            if (this.inputState.guessing == 0) {
                stringTemplateToken = new StringTemplateToken(33, new String(this.text.getBuffer(), length, this.text.length() - length), mTEMPLATE_ARGS);
                token = stringTemplateToken;
                while (true) {
                    if (mo75LA(1) != '\\' && mo75LA(2) == '{') {
                        int length4 = this.text.length();
                        match('\\');
                        this.text.setLength(length4);
                        match('{');
                    } else if (mo75LA(1) != '\\' && mo75LA(2) == '}') {
                        int length5 = this.text.length();
                        match('\\');
                        this.text.setLength(length5);
                        match('}');
                    } else if (mo75LA(1) != '\\' && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
                        mESC_CHAR(false, false);
                    } else if (mo75LA(1) != '{') {
                        mNESTED_ANONYMOUS_TEMPLATE(false);
                    } else if (!_tokenSet_4.member(mo75LA(1))) {
                        break;
                    } else {
                        matchNot('}');
                    }
                }
                if (this.inputState.guessing == 0 && stringTemplateToken != null) {
                    stringTemplateToken.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
                }
                int length6 = this.text.length();
                match('}');
                this.text.setLength(length6);
                if (z && token == null) {
                    token = makeToken(33);
                    token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
                }
                this._returnToken = token;
            }
        } else if (mo75LA(1) < 3 || mo75LA(1) > 65534) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        stringTemplateToken = null;
        token = stringTemplateToken;
        while (true) {
            if (mo75LA(1) != '\\') {
            }
            if (mo75LA(1) != '\\') {
            }
            if (mo75LA(1) != '\\') {
            }
            if (mo75LA(1) != '{') {
            }
        }
        if (this.inputState.guessing == 0) {
            stringTemplateToken.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        int length62 = this.text.length();
        match('}');
        this.text.setLength(length62);
        if (z) {
            token = makeToken(33);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    protected final List mTEMPLATE_ARGS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        ArrayList arrayList = new ArrayList();
        int length = this.text.length();
        char LA = mo75LA(1);
        if (LA == '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
            int length2 = this.text.length();
            mWS_CHAR(false);
            this.text.setLength(length2);
        } else if (LA != '_') {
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
        int length3 = this.text.length();
        mID(true);
        this.text.setLength(length3);
        Token token2 = this._returnToken;
        if (this.inputState.guessing == 0) {
            arrayList.add(token2.getText());
        }
        while (_tokenSet_5.member(mo75LA(1)) && _tokenSet_6.member(mo75LA(2))) {
            char LA2 = mo75LA(1);
            if (LA2 != '\t' || LA2 == '\n' || LA2 == '\r' || LA2 == ' ') {
                int length4 = this.text.length();
                mWS_CHAR(false);
                this.text.setLength(length4);
            } else if (LA2 != ',') {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            int length5 = this.text.length();
            match(',');
            this.text.setLength(length5);
            char LA3 = mo75LA(1);
            if (LA3 == '\t' && LA3 != '\n' && LA3 != '\r' && LA3 != ' ') {
                if (LA3 != '_') {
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
                            while (_tokenSet_5.member(mo75LA(1))) {
                                char LA22 = mo75LA(1);
                                if (LA22 != '\t') {
                                }
                                int length42 = this.text.length();
                                mWS_CHAR(false);
                                this.text.setLength(length42);
                                int length52 = this.text.length();
                                match(',');
                                this.text.setLength(length52);
                                char LA32 = mo75LA(1);
                                if (LA32 == '\t') {
                                }
                                int length6 = this.text.length();
                                mWS_CHAR(false);
                                this.text.setLength(length6);
                                break;
                            }
                            break;
                    }
                }
            } else {
                int length62 = this.text.length();
                mWS_CHAR(false);
                this.text.setLength(length62);
            }
            int length7 = this.text.length();
            mID(true);
            this.text.setLength(length7);
            Token token3 = this._returnToken;
            if (this.inputState.guessing == 0) {
                arrayList.add(token3.getText());
            }
        }
        char LA4 = mo75LA(1);
        if (LA4 == '\t' || LA4 == '\n' || LA4 == '\r' || LA4 == ' ') {
            int length8 = this.text.length();
            mWS_CHAR(false);
            this.text.setLength(length8);
        } else if (LA4 != '|') {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        int length9 = this.text.length();
        match('|');
        this.text.setLength(length9);
        if (z) {
            token = makeToken(39);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
        return arrayList;
    }

    protected final void mWS_CHAR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        char LA = mo75LA(1);
        if (LA == '\t') {
            match('\t');
        } else if (LA == '\n') {
            match('\n');
            if (this.inputState.guessing == 0) {
                newline();
            }
        } else if (LA == '\r') {
            match('\r');
        } else if (LA == ' ') {
            match(' ');
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(43);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mNESTED_ANONYMOUS_TEMPLATE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('{');
        while (true) {
            if (mo75LA(1) == '\\' && mo75LA(2) == '{') {
                int length2 = this.text.length();
                match('\\');
                this.text.setLength(length2);
                match('{');
            } else if (mo75LA(1) == '\\' && mo75LA(2) == '}') {
                int length3 = this.text.length();
                match('\\');
                this.text.setLength(length3);
                match('}');
            } else if (mo75LA(1) == '\\' && mo75LA(2) >= 3 && mo75LA(2) <= 65534) {
                mESC_CHAR(false, false);
            } else if (mo75LA(1) == '{') {
                mNESTED_ANONYMOUS_TEMPLATE(false);
            } else if (!_tokenSet_4.member(mo75LA(1))) {
                break;
            } else {
                matchNot('}');
            }
        }
        match('}');
        if (z) {
            token = makeToken(40);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mLBRACK(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('[');
        if (z) {
            token = makeToken(36);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mRBRACK(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(']');
        if (z) {
            token = makeToken(37);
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
            token = makeToken(16);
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
            token = makeToken(17);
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
            token = makeToken(19);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mDOT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('.');
        if (z) {
            token = makeToken(25);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mASSIGN(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('=');
        if (z) {
            token = makeToken(21);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mCOLON(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(':');
        if (z) {
            token = makeToken(22);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mPLUS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('+');
        if (z) {
            token = makeToken(24);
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
            token = makeToken(15);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mNOT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('!');
        if (z) {
            token = makeToken(23);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mDOTDOTDOT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("...");
        if (z) {
            token = makeToken(38);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mWS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (true) {
            char LA = mo75LA(1);
            if (LA == '\t') {
                match('\t');
            } else if (LA == '\n') {
                match('\n');
                if (this.inputState.guessing == 0) {
                    newline();
                }
            } else if (LA == '\r') {
                match('\r');
            } else if (LA != ' ') {
                break;
            } else {
                match(' ');
            }
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        int i2 = this.inputState.guessing == 0 ? -1 : 42;
        if (!z || i2 == -1) {
            token = null;
        } else {
            token = makeToken(i2);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    private static final long[] mk_tokenSet_0() {
        long[] jArr = new long[2048];
        jArr[0] = -17179869192L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_1() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 4294977024L;
        jArr[1] = 576460745995190270L;
        return jArr;
    }

    private static final long[] mk_tokenSet_2() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 288107235144377856L;
        jArr[1] = 1729382250602037246L;
        return jArr;
    }

    private static final long[] mk_tokenSet_3() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 4294977024L;
        return jArr;
    }

    private static final long[] mk_tokenSet_4() {
        long[] jArr = new long[2048];
        jArr[0] = -8;
        jArr[1] = -2882303761785552897L;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_5() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 17596481021440L;
        return jArr;
    }

    private static final long[] mk_tokenSet_6() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 17596481021440L;
        jArr[1] = 576460745995190270L;
        return jArr;
    }
}
