package antlr;

import antlr.collections.impl.BitSet;
import java.io.InputStream;
import java.io.Reader;
import java.util.Hashtable;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class ANTLRLexer extends CharScanner implements ANTLRTokenTypes, TokenStream {
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    public static final BitSet _tokenSet_2 = new BitSet(mk_tokenSet_2());
    public static final BitSet _tokenSet_3 = new BitSet(mk_tokenSet_3());
    public static final BitSet _tokenSet_4 = new BitSet(mk_tokenSet_4());
    public static final BitSet _tokenSet_5 = new BitSet(mk_tokenSet_5());

    public static int escapeCharValue(String str) {
        int digit;
        int digit2;
        char charAt;
        char charAt2;
        if (str.charAt(1) != '\\') {
            return 0;
        }
        char charAt3 = str.charAt(2);
        int i = 34;
        if (charAt3 != '\"') {
            i = 39;
            if (charAt3 != '\'') {
                if (charAt3 == '\\') {
                    return 92;
                }
                if (charAt3 == 'b') {
                    return 8;
                }
                if (charAt3 == 'f') {
                    return 12;
                }
                if (charAt3 == 'n') {
                    return 10;
                }
                if (charAt3 == 'r') {
                    return 13;
                }
                if (charAt3 == 't') {
                    return 9;
                }
                if (charAt3 == 'u') {
                    if (str.length() != 8) {
                        return 0;
                    }
                    digit = (Character.digit(str.charAt(3), 16) << 12) + (Character.digit(str.charAt(4), 16) << 8) + (Character.digit(str.charAt(5), 16) << 4);
                    digit2 = Character.digit(str.charAt(6), 16);
                } else {
                    switch (charAt3) {
                        case '0':
                        case '1':
                        case '2':
                        case '3':
                            if (str.length() > 5 && Character.isDigit(str.charAt(4))) {
                                digit = ((str.charAt(2) - '0') << 6) + ((str.charAt(3) - '0') << 3);
                                charAt2 = str.charAt(4);
                            } else if (str.length() > 4 && Character.isDigit(str.charAt(3))) {
                                digit = (str.charAt(2) - '0') << 3;
                                charAt2 = str.charAt(3);
                            } else {
                                charAt = str.charAt(2);
                                break;
                            }
                            digit2 = charAt2 - '0';
                            break;
                        case '4':
                        case '5':
                        case '6':
                        case '7':
                            if (str.length() > 4 && Character.isDigit(str.charAt(3))) {
                                digit = (str.charAt(2) - '0') << 3;
                                charAt2 = str.charAt(3);
                                digit2 = charAt2 - '0';
                                break;
                            } else {
                                charAt = str.charAt(2);
                                break;
                            }
                            break;
                    }
                    return 0;
                }
                return digit + digit2;
            }
        }
        return i;
    }

    public static int tokenTypeForCharLiteral(String str) {
        if (str.length() > 3) {
            return escapeCharValue(str);
        }
        return str.charAt(1);
    }

    public ANTLRLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public ANTLRLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public ANTLRLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public ANTLRLexer(LexerSharedInputState lexerSharedInputState) {
        super(lexerSharedInputState);
        this.caseSensitiveLiterals = true;
        setCaseSensitive(true);
        this.literals = new Hashtable();
        this.literals.put(new ANTLRHashString("public", this), new Integer(31));
        this.literals.put(new ANTLRHashString("class", this), new Integer(10));
        this.literals.put(new ANTLRHashString("header", this), new Integer(5));
        this.literals.put(new ANTLRHashString("throws", this), new Integer(37));
        this.literals.put(new ANTLRHashString("lexclass", this), new Integer(9));
        this.literals.put(new ANTLRHashString("catch", this), new Integer(40));
        this.literals.put(new ANTLRHashString("private", this), new Integer(32));
        this.literals.put(new ANTLRHashString("options", this), new Integer(51));
        this.literals.put(new ANTLRHashString("extends", this), new Integer(11));
        this.literals.put(new ANTLRHashString("protected", this), new Integer(30));
        this.literals.put(new ANTLRHashString("TreeParser", this), new Integer(13));
        this.literals.put(new ANTLRHashString("Parser", this), new Integer(29));
        this.literals.put(new ANTLRHashString("Lexer", this), new Integer(12));
        this.literals.put(new ANTLRHashString("returns", this), new Integer(35));
        this.literals.put(new ANTLRHashString("charVocabulary", this), new Integer(18));
        this.literals.put(new ANTLRHashString("tokens", this), new Integer(4));
        this.literals.put(new ANTLRHashString("exception", this), new Integer(39));
    }

    @Override // antlr.TokenStream
    public Token nextToken() throws TokenStreamException {
        do {
            resetText();
            try {
                try {
                    char LA = mo75LA(1);
                    if (LA != '\t' && LA != '\n' && LA != '\r') {
                        if (LA == '^') {
                            mCARET(true);
                            Token token = this._returnToken;
                        } else if (LA == '>') {
                            mCLOSE_ELEMENT_OPTION(true);
                            Token token2 = this._returnToken;
                        } else if (LA == '?') {
                            mQUESTION(true);
                            Token token3 = this._returnToken;
                        } else {
                            switch (LA) {
                                case ' ':
                                    break;
                                case '!':
                                    mBANG(true);
                                    Token token4 = this._returnToken;
                                    break;
                                case '\"':
                                    mSTRING_LITERAL(true);
                                    Token token5 = this._returnToken;
                                    break;
                                case '#':
                                    mTREE_BEGIN(true);
                                    Token token6 = this._returnToken;
                                    break;
                                default:
                                    switch (LA) {
                                        case '\'':
                                            mCHAR_LITERAL(true);
                                            Token token7 = this._returnToken;
                                            break;
                                        case '(':
                                            mLPAREN(true);
                                            Token token8 = this._returnToken;
                                            break;
                                        case ')':
                                            mRPAREN(true);
                                            Token token9 = this._returnToken;
                                            break;
                                        case '*':
                                            mSTAR(true);
                                            Token token10 = this._returnToken;
                                            break;
                                        case '+':
                                            mPLUS(true);
                                            Token token11 = this._returnToken;
                                            break;
                                        case ',':
                                            mCOMMA(true);
                                            Token token12 = this._returnToken;
                                            break;
                                        default:
                                            switch (LA) {
                                                case '/':
                                                    mCOMMENT(true);
                                                    Token token13 = this._returnToken;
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
                                                    mINT(true);
                                                    Token token14 = this._returnToken;
                                                    break;
                                                case ':':
                                                    mCOLON(true);
                                                    Token token15 = this._returnToken;
                                                    break;
                                                case ';':
                                                    mSEMI(true);
                                                    Token token16 = this._returnToken;
                                                    break;
                                                case '<':
                                                    mOPEN_ELEMENT_OPTION(true);
                                                    Token token17 = this._returnToken;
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
                                                            mTOKEN_REF(true);
                                                            Token token18 = this._returnToken;
                                                            break;
                                                        case '[':
                                                            mARG_ACTION(true);
                                                            Token token19 = this._returnToken;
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
                                                                    mRULE_REF(true);
                                                                    Token token20 = this._returnToken;
                                                                    break;
                                                                case '{':
                                                                    mACTION(true);
                                                                    Token token21 = this._returnToken;
                                                                    break;
                                                                case '|':
                                                                    mOR(true);
                                                                    Token token22 = this._returnToken;
                                                                    break;
                                                                case '}':
                                                                    mRCURLY(true);
                                                                    Token token23 = this._returnToken;
                                                                    break;
                                                                case '~':
                                                                    mNOT_OP(true);
                                                                    Token token24 = this._returnToken;
                                                                    break;
                                                                default:
                                                                    if (mo75LA(1) == '=' && mo75LA(2) == '>') {
                                                                        mIMPLIES(true);
                                                                        Token token25 = this._returnToken;
                                                                        break;
                                                                    } else if (mo75LA(1) == '.' && mo75LA(2) == '.') {
                                                                        mRANGE(true);
                                                                        Token token26 = this._returnToken;
                                                                        break;
                                                                    } else if (mo75LA(1) == '=') {
                                                                        mASSIGN(true);
                                                                        Token token27 = this._returnToken;
                                                                        break;
                                                                    } else if (mo75LA(1) == '.') {
                                                                        mWILDCARD(true);
                                                                        Token token28 = this._returnToken;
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
                    }
                    mWS(true);
                    Token token29 = this._returnToken;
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
        } else if (LA == ' ') {
            match(' ');
        } else if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
            match('\r');
            match('\n');
            newline();
        } else if (mo75LA(1) == '\r') {
            match('\r');
            newline();
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        this._returnToken = null;
    }

    public final void mCOMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int type;
        Token token;
        int length = this.text.length();
        if (mo75LA(1) == '/' && mo75LA(2) == '/') {
            mSL_COMMENT(false);
            type = 53;
        } else if (mo75LA(1) == '/' && mo75LA(2) == '*') {
            mML_COMMENT(true);
            type = this._returnToken.getType();
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (type != 8) {
            type = -1;
        }
        if (!z || type == -1) {
            token = null;
        } else {
            token = makeToken(type);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    protected final void mSL_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("//");
        while (true) {
            BitSet bitSet = _tokenSet_0;
            if (!bitSet.member(mo75LA(1))) {
                break;
            } else {
                match(bitSet);
            }
        }
        if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
            match('\r');
            match('\n');
        } else if (mo75LA(1) == '\r') {
            match('\r');
        } else if (mo75LA(1) == '\n') {
            match('\n');
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        newline();
        if (z) {
            token = makeToken(54);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mML_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int i;
        Token token;
        int length = this.text.length();
        match("/*");
        if (mo75LA(1) == '*' && mo75LA(2) >= 3 && mo75LA(2) <= 255 && mo75LA(2) != '/') {
            match('*');
            i = 8;
        } else {
            if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            i = 55;
        }
        while (true) {
            if (mo75LA(1) == '*' && mo75LA(2) == '/') {
                break;
            }
            if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
                match('\r');
                match('\n');
                newline();
            } else if (mo75LA(1) == '\r' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                match('\r');
                newline();
            } else {
                BitSet bitSet = _tokenSet_0;
                if (bitSet.member(mo75LA(1)) && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                    match(bitSet);
                } else {
                    if (mo75LA(1) != '\n') {
                        break;
                    }
                    match('\n');
                    newline();
                }
            }
        }
        match("*/");
        if (!z || i == -1) {
            token = null;
        } else {
            token = makeToken(i);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    public final void mOPEN_ELEMENT_OPTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(Typography.less);
        if (z) {
            token = makeToken(25);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mCLOSE_ELEMENT_OPTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match(Typography.greater);
        if (z) {
            token = makeToken(26);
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
            token = makeToken(38);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mQUESTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('?');
        if (z) {
            token = makeToken(45);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mTREE_BEGIN(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("#(");
        if (z) {
            token = makeToken(44);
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
            token = makeToken(27);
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
            token = makeToken(28);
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
            token = makeToken(36);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mSTAR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('*');
        if (z) {
            token = makeToken(46);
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
            token = makeToken(47);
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
            token = makeToken(15);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mIMPLIES(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("=>");
        if (z) {
            token = makeToken(48);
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
            token = makeToken(16);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mCARET(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('^');
        if (z) {
            token = makeToken(49);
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
            token = makeToken(33);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mOR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('|');
        if (z) {
            token = makeToken(21);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mWILDCARD(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('.');
        if (z) {
            token = makeToken(50);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mRANGE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("..");
        if (z) {
            token = makeToken(22);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mNOT_OP(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('~');
        if (z) {
            token = makeToken(42);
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
            token = makeToken(17);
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
        } else if (_tokenSet_1.member(mo75LA(1))) {
            matchNot('\'');
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        match('\'');
        if (z) {
            token = makeToken(19);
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
                    if (mo75LA(1) >= '0' && mo75LA(1) <= '7' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                        matchRange('0', '7');
                        if (mo75LA(1) >= '0' && mo75LA(1) <= '7' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                            matchRange('0', '7');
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
                    if (mo75LA(1) >= '0' && mo75LA(1) <= '7' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                        matchRange('0', '7');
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
            token = makeToken(56);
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
            } else if (!_tokenSet_2.member(mo75LA(1))) {
                break;
            } else {
                matchNot(Typography.quote);
            }
        }
        match(Typography.quote);
        if (z) {
            token = makeToken(6);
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
            token = makeToken(58);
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
            token = makeToken(57);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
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
            token = makeToken(20);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mARG_ACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        mNESTED_ARG_ACTION(false);
        setText(StringUtils.stripFrontBack(getText(), "[", "]"));
        if (z) {
            token = makeToken(34);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mNESTED_ARG_ACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('[');
        while (true) {
            char LA = mo75LA(1);
            if (LA == '\n') {
                match('\n');
                newline();
            } else if (LA == '\"') {
                mSTRING_LITERAL(false);
            } else if (LA == '\'') {
                mCHAR_LITERAL(false);
            } else if (LA == '[') {
                mNESTED_ARG_ACTION(false);
            } else if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
                match('\r');
                match('\n');
                newline();
            } else if (mo75LA(1) == '\r' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                match('\r');
                newline();
            } else if (!_tokenSet_3.member(mo75LA(1))) {
                break;
            } else {
                matchNot(']');
            }
        }
        match(']');
        if (z) {
            token = makeToken(59);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int i;
        int length = this.text.length();
        int line = getLine();
        int column = getColumn();
        mNESTED_ACTION(false);
        if (mo75LA(1) == '?') {
            match('?');
            i = 43;
        } else {
            i = 7;
        }
        if (i == 7) {
            setText(StringUtils.stripFrontBack(getText(), "{", "}"));
        } else {
            setText(StringUtils.stripFrontBack(getText(), "{", "}?"));
        }
        CommonToken commonToken = new CommonToken(i, new String(this.text.getBuffer(), length, this.text.length() - length));
        commonToken.setLine(line);
        commonToken.setColumn(column);
        this._returnToken = commonToken;
    }

    protected final void mNESTED_ACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('{');
        while (mo75LA(1) != '}') {
            if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
                    match('\r');
                    match('\n');
                    newline();
                } else if (mo75LA(1) == '\r' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                    match('\r');
                    newline();
                } else if (mo75LA(1) == '\n') {
                    match('\n');
                    newline();
                } else {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
            } else if (mo75LA(1) == '{' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                mNESTED_ACTION(false);
            } else if (mo75LA(1) == '\'' && _tokenSet_4.member(mo75LA(2))) {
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
            token = makeToken(60);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x0019, code lost:
    
        switch(r3) {
            case 65: goto L22;
            case 66: goto L22;
            case 67: goto L22;
            case 68: goto L22;
            case 69: goto L22;
            case 70: goto L22;
            case 71: goto L22;
            case 72: goto L22;
            case 73: goto L22;
            case 74: goto L22;
            case 75: goto L22;
            case 76: goto L22;
            case 77: goto L22;
            case 78: goto L22;
            case 79: goto L22;
            case 80: goto L22;
            case 81: goto L22;
            case 82: goto L22;
            case 83: goto L22;
            case 84: goto L22;
            case 85: goto L22;
            case 86: goto L22;
            case 87: goto L22;
            case 88: goto L22;
            case 89: goto L22;
            case 90: goto L22;
            default: goto L24;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0050, code lost:
    
        matchRange('A', 'Z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x001c, code lost:
    
        switch(r3) {
            case 97: goto L16;
            case 98: goto L16;
            case 99: goto L16;
            case 100: goto L16;
            case 101: goto L16;
            case 102: goto L16;
            case 103: goto L16;
            case 104: goto L16;
            case 105: goto L16;
            case 106: goto L16;
            case 107: goto L16;
            case 108: goto L16;
            case 109: goto L16;
            case 110: goto L16;
            case 111: goto L16;
            case 112: goto L16;
            case 113: goto L16;
            case 114: goto L16;
            case 115: goto L16;
            case 116: goto L16;
            case 117: goto L16;
            case 118: goto L16;
            case 119: goto L16;
            case 120: goto L16;
            case 121: goto L16;
            case 122: goto L16;
            default: goto L23;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0048, code lost:
    
        matchRange('a', 'z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x001f, code lost:
    
        r1 = testLiteralsTable(24);
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x0025, code lost:
    
        if (r6 == false) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0028, code lost:
    
        if (r1 == (-1)) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x002a, code lost:
    
        r6 = makeToken(r1);
        r6.setText(new java.lang.String(r5.text.getBuffer(), r0, r5.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0045, code lost:
    
        r5._returnToken = r6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0047, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0044, code lost:
    
        r6 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void mTOKEN_REF(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        matchRange('A', 'Z');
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

    public final void mRULE_REF(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int mINTERNAL_RULE_REF = mINTERNAL_RULE_REF(false);
        if (mINTERNAL_RULE_REF == 51) {
            mWS_LOOP(false);
            if (mo75LA(1) == '{') {
                match('{');
                mINTERNAL_RULE_REF = 14;
            }
        } else if (mINTERNAL_RULE_REF == 4) {
            mWS_LOOP(false);
            if (mo75LA(1) == '{') {
                match('{');
                mINTERNAL_RULE_REF = 23;
            }
        }
        if (!z || mINTERNAL_RULE_REF == -1) {
            token = null;
        } else {
            token = makeToken(mINTERNAL_RULE_REF);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x0019, code lost:
    
        switch(r3) {
            case 65: goto L20;
            case 66: goto L20;
            case 67: goto L20;
            case 68: goto L20;
            case 69: goto L20;
            case 70: goto L20;
            case 71: goto L20;
            case 72: goto L20;
            case 73: goto L20;
            case 74: goto L20;
            case 75: goto L20;
            case 76: goto L20;
            case 77: goto L20;
            case 78: goto L20;
            case 79: goto L20;
            case 80: goto L20;
            case 81: goto L20;
            case 82: goto L20;
            case 83: goto L20;
            case 84: goto L20;
            case 85: goto L20;
            case 86: goto L20;
            case 87: goto L20;
            case 88: goto L20;
            case 89: goto L20;
            case 90: goto L20;
            default: goto L22;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x004b, code lost:
    
        matchRange('A', 'Z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x001c, code lost:
    
        switch(r3) {
            case 97: goto L14;
            case 98: goto L14;
            case 99: goto L14;
            case 100: goto L14;
            case 101: goto L14;
            case 102: goto L14;
            case 103: goto L14;
            case 104: goto L14;
            case 105: goto L14;
            case 106: goto L14;
            case 107: goto L14;
            case 108: goto L14;
            case 109: goto L14;
            case 110: goto L14;
            case 111: goto L14;
            case 112: goto L14;
            case 113: goto L14;
            case 114: goto L14;
            case 115: goto L14;
            case 116: goto L14;
            case 117: goto L14;
            case 118: goto L14;
            case 119: goto L14;
            case 120: goto L14;
            case 121: goto L14;
            case 122: goto L14;
            default: goto L21;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0047, code lost:
    
        matchRange('a', 'z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x001f, code lost:
    
        r1 = testLiteralsTable(41);
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x0025, code lost:
    
        if (r6 == false) goto L11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0027, code lost:
    
        r6 = makeToken(62);
        r6.setText(new java.lang.String(r5.text.getBuffer(), r0, r5.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0044, code lost:
    
        r5._returnToken = r6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0046, code lost:
    
        return r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0043, code lost:
    
        r6 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final int mINTERNAL_RULE_REF(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        matchRange('a', 'z');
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

    protected final void mWS_LOOP(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        while (true) {
            char LA = mo75LA(1);
            if (LA == '\t' || LA == '\n' || LA == '\r' || LA == ' ') {
                mWS(false);
            } else if (LA != '/') {
                break;
            } else {
                mCOMMENT(false);
            }
        }
        if (z) {
            token = makeToken(61);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mWS_OPT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        if (_tokenSet_5.member(mo75LA(1))) {
            mWS(false);
        }
        if (z) {
            token = makeToken(63);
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
        jArr[0] = -549755813896L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_2() {
        long[] jArr = new long[8];
        jArr[0] = -17179869192L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_3() {
        long[] jArr = new long[8];
        jArr[0] = -566935692296L;
        jArr[1] = -671088641;
        for (int i = 2; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_4() {
        long[] jArr = new long[8];
        jArr[0] = -549755813896L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_5() {
        return new long[]{4294977024L, 0, 0, 0, 0};
    }
}
