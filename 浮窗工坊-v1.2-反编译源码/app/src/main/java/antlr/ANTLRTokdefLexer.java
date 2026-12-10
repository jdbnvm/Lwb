package antlr;

import antlr.collections.impl.BitSet;
import java.io.InputStream;
import java.io.Reader;
import java.util.Hashtable;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class ANTLRTokdefLexer extends CharScanner implements ANTLRTokdefParserTokenTypes, TokenStream {
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    public static final BitSet _tokenSet_2 = new BitSet(mk_tokenSet_2());
    public static final BitSet _tokenSet_3 = new BitSet(mk_tokenSet_3());

    public ANTLRTokdefLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public ANTLRTokdefLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public ANTLRTokdefLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public ANTLRTokdefLexer(LexerSharedInputState lexerSharedInputState) {
        super(lexerSharedInputState);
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
                    char LA = mo75LA(1);
                    if (LA == '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
                        mWS(true);
                        Token token = this._returnToken;
                    } else if (LA == '\"') {
                        mSTRING(true);
                        Token token2 = this._returnToken;
                    } else if (LA == '=') {
                        mASSIGN(true);
                        Token token3 = this._returnToken;
                    } else if (LA == '(') {
                        mLPAREN(true);
                        Token token4 = this._returnToken;
                    } else if (LA == ')') {
                        mRPAREN(true);
                        Token token5 = this._returnToken;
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
                                mINT(true);
                                Token token6 = this._returnToken;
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
                                                if (mo75LA(1) == '/' && mo75LA(2) == '/') {
                                                    mSL_COMMENT(true);
                                                    Token token7 = this._returnToken;
                                                    break;
                                                } else if (mo75LA(1) == '/' && mo75LA(2) == '*') {
                                                    mML_COMMENT(true);
                                                    Token token8 = this._returnToken;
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
                                        Token token9 = this._returnToken;
                                        break;
                                }
                        }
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

    public final void mWS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        char LA = mo75LA(1);
        if (LA == '\t') {
            match('\t');
        } else if (LA == '\n') {
            match('\n');
            newline();
        } else if (LA == '\r') {
            match('\r');
            if (mo75LA(1) == '\n') {
                match('\n');
            }
            newline();
        } else if (LA == ' ') {
            match(' ');
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        this._returnToken = null;
    }

    public final void mSL_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        match("//");
        while (true) {
            BitSet bitSet = _tokenSet_0;
            if (!bitSet.member(mo75LA(1))) {
                break;
            } else {
                match(bitSet);
            }
        }
        char LA = mo75LA(1);
        if (LA == '\n') {
            match('\n');
        } else if (LA == '\r') {
            match('\r');
            if (mo75LA(1) == '\n') {
                match('\n');
            }
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        newline();
        this._returnToken = null;
    }

    public final void mML_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        match("/*");
        while (true) {
            if (mo75LA(1) == '*' && _tokenSet_1.member(mo75LA(2))) {
                match('*');
                matchNot('/');
            } else if (mo75LA(1) == '\n') {
                match('\n');
                newline();
            } else if (_tokenSet_2.member(mo75LA(1))) {
                matchNot('*');
            } else {
                match("*/");
                this._returnToken = null;
                return;
            }
        }
    }

    public final void mLPAREN(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('(');
        if (z) {
            token = makeToken(7);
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
            token = makeToken(8);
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
            token = makeToken(6);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mSTRING(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(Typography.quote);
        while (true) {
            if (mo75LA(1) == '\\') {
                mESC(false);
            } else if (!_tokenSet_3.member(mo75LA(1))) {
                break;
            } else {
                matchNot(Typography.quote);
            }
        }
        match(Typography.quote);
        if (z) {
            token = makeToken(5);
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
            token = makeToken(13);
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
            token = makeToken(14);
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
            token = makeToken(15);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:21:0x0041, code lost:
    
        switch(r2) {
            case 65: goto L23;
            case 66: goto L23;
            case 67: goto L23;
            case 68: goto L23;
            case 69: goto L23;
            case 70: goto L23;
            case 71: goto L23;
            case 72: goto L23;
            case 73: goto L23;
            case 74: goto L23;
            case 75: goto L23;
            case 76: goto L23;
            case 77: goto L23;
            case 78: goto L23;
            case 79: goto L23;
            case 80: goto L23;
            case 81: goto L23;
            case 82: goto L23;
            case 83: goto L23;
            case 84: goto L23;
            case 85: goto L23;
            case 86: goto L23;
            case 87: goto L23;
            case 88: goto L23;
            case 89: goto L23;
            case 90: goto L23;
            default: goto L27;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x006c, code lost:
    
        matchRange('A', 'Z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0044, code lost:
    
        switch(r2) {
            case 97: goto L19;
            case 98: goto L19;
            case 99: goto L19;
            case 100: goto L19;
            case 101: goto L19;
            case 102: goto L19;
            case 103: goto L19;
            case 104: goto L19;
            case 105: goto L19;
            case 106: goto L19;
            case 107: goto L19;
            case 108: goto L19;
            case 109: goto L19;
            case 110: goto L19;
            case 111: goto L19;
            case 112: goto L19;
            case 113: goto L19;
            case 114: goto L19;
            case 115: goto L19;
            case 116: goto L19;
            case 117: goto L19;
            case 118: goto L19;
            case 119: goto L19;
            case 120: goto L19;
            case 121: goto L19;
            case 122: goto L19;
            default: goto L24;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0068, code lost:
    
        matchRange('a', 'z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0047, code lost:
    
        if (r9 == false) goto L16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0049, code lost:
    
        r9 = makeToken(4);
        r9.setText(new java.lang.String(r8.text.getBuffer(), r0, r8.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0065, code lost:
    
        r8._returnToken = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0067, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0064, code lost:
    
        r9 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void mID(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        char LA = mo75LA(1);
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
        while (true) {
            char LA2 = mo75LA(1);
            if (LA2 == '_') {
                match('_');
            } else {
                switch (LA2) {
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
            mDIGIT(false);
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(9);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    private static final long[] mk_tokenSet_0() {
        long[] jArr = new long[8];
        jArr[0] = -9224;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_1() {
        long[] jArr = new long[8];
        jArr[0] = -140737488355336L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_2() {
        long[] jArr = new long[8];
        jArr[0] = -4398046512136L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_3() {
        long[] jArr = new long[8];
        jArr[0] = -17179869192L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }
}
