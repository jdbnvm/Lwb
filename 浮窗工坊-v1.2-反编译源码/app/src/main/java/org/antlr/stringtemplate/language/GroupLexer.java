package org.antlr.stringtemplate.language;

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

/* loaded from: classes3.dex */
public class GroupLexer extends CharScanner implements GroupParserTokenTypes, TokenStream {
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    public static final BitSet _tokenSet_2 = new BitSet(mk_tokenSet_2());

    public GroupLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public GroupLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public GroupLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public GroupLexer(LexerSharedInputState lexerSharedInputState) {
        super(lexerSharedInputState);
        this.caseSensitiveLiterals = true;
        setCaseSensitive(true);
        this.literals = new Hashtable();
        this.literals.put(new ANTLRHashString("default", this), new Integer(21));
        this.literals.put(new ANTLRHashString("group", this), new Integer(4));
        this.literals.put(new ANTLRHashString("implements", this), new Integer(7));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // antlr.TokenStream
    public Token nextToken() throws TokenStreamException {
        do {
            resetText();
            try {
                try {
                    char LA = mo75LA(1);
                    if (LA == '\t' || LA == '\n' || LA == '\f' || LA == '\r' || LA == ' ') {
                        mWS(true);
                        Token token = this._returnToken;
                    } else if (LA == '\"') {
                        mSTRING(true);
                        Token token2 = this._returnToken;
                    } else if (LA == '.') {
                        mDOT(true);
                        Token token3 = this._returnToken;
                    } else if (LA != ']') {
                        if (LA != '_') {
                            switch (LA) {
                                case '(':
                                    mLPAREN(true);
                                    Token token4 = this._returnToken;
                                    break;
                                case ')':
                                    mRPAREN(true);
                                    Token token5 = this._returnToken;
                                    break;
                                case '*':
                                    mSTAR(true);
                                    Token token6 = this._returnToken;
                                    break;
                                case '+':
                                    mPLUS(true);
                                    Token token7 = this._returnToken;
                                    break;
                                case ',':
                                    mCOMMA(true);
                                    Token token8 = this._returnToken;
                                    break;
                                default:
                                    switch (LA) {
                                        case ';':
                                            mSEMI(true);
                                            Token token9 = this._returnToken;
                                            break;
                                        case '<':
                                            mBIGSTRING(true);
                                            Token token10 = this._returnToken;
                                            break;
                                        case '=':
                                            mASSIGN(true);
                                            Token token11 = this._returnToken;
                                            break;
                                        default:
                                            switch (LA) {
                                                case '?':
                                                    mOPTIONAL(true);
                                                    Token token12 = this._returnToken;
                                                    break;
                                                case '@':
                                                    mAT(true);
                                                    Token token13 = this._returnToken;
                                                    break;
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
                                                    Token token14 = this._returnToken;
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
                                                            Token token15 = this._returnToken;
                                                            break;
                                                        default:
                                                            if (mo75LA(1) == ':' && mo75LA(2) == ':') {
                                                                mDEFINED_TO_BE(true);
                                                                Token token16 = this._returnToken;
                                                                break;
                                                            } else if (mo75LA(1) == '/' && mo75LA(2) == '/') {
                                                                mSL_COMMENT(true);
                                                                Token token17 = this._returnToken;
                                                                break;
                                                            } else if (mo75LA(1) == '/' && mo75LA(2) == '*') {
                                                                mML_COMMENT(true);
                                                                Token token18 = this._returnToken;
                                                                break;
                                                            } else if (mo75LA(1) == ':') {
                                                                mCOLON(true);
                                                                Token token19 = this._returnToken;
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
                        mID(true);
                        Token token20 = this._returnToken;
                    } else {
                        mRBRACK(true);
                        Token token21 = this._returnToken;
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

    /* JADX WARN: Code restructure failed: missing block: B:25:0x0046, code lost:
    
        switch(r2) {
            case 65: goto L30;
            case 66: goto L30;
            case 67: goto L30;
            case 68: goto L30;
            case 69: goto L30;
            case 70: goto L30;
            case 71: goto L30;
            case 72: goto L30;
            case 73: goto L30;
            case 74: goto L30;
            case 75: goto L30;
            case 76: goto L30;
            case 77: goto L30;
            case 78: goto L30;
            case 79: goto L30;
            case 80: goto L30;
            case 81: goto L30;
            case 82: goto L30;
            case 83: goto L30;
            case 84: goto L30;
            case 85: goto L30;
            case 86: goto L30;
            case 87: goto L30;
            case 88: goto L30;
            case 89: goto L30;
            case 90: goto L30;
            default: goto L33;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0078, code lost:
    
        matchRange('A', 'Z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0049, code lost:
    
        switch(r2) {
            case 97: goto L23;
            case 98: goto L23;
            case 99: goto L23;
            case 100: goto L23;
            case 101: goto L23;
            case 102: goto L23;
            case 103: goto L23;
            case 104: goto L23;
            case 105: goto L23;
            case 106: goto L23;
            case 107: goto L23;
            case 108: goto L23;
            case 109: goto L23;
            case 110: goto L23;
            case 111: goto L23;
            case 112: goto L23;
            case 113: goto L23;
            case 114: goto L23;
            case 115: goto L23;
            case 116: goto L23;
            case 117: goto L23;
            case 118: goto L23;
            case 119: goto L23;
            case 120: goto L23;
            case 121: goto L23;
            case 122: goto L23;
            default: goto L31;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0074, code lost:
    
        matchRange('a', 'z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x004c, code lost:
    
        r1 = testLiteralsTable(5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x0051, code lost:
    
        if (r10 == false) goto L20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x0054, code lost:
    
        if (r1 == (-1)) goto L20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0056, code lost:
    
        r10 = makeToken(r1);
        r10.setText(new java.lang.String(r9.text.getBuffer(), r0, r9.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0071, code lost:
    
        r9._returnToken = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0073, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0070, code lost:
    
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
            if (LA == '-') {
                match('-');
            } else if (LA != '_') {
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
            } else {
                match('_');
            }
        }
    }

    public final void mSTRING(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match(Typography.quote);
        this.text.setLength(length2);
        while (true) {
            if (mo75LA(1) == '\\' && mo75LA(2) == '\"') {
                int length3 = this.text.length();
                match('\\');
                this.text.setLength(length3);
                match(Typography.quote);
            } else if (mo75LA(1) == '\\' && _tokenSet_0.member(mo75LA(2))) {
                match('\\');
                matchNot(Typography.quote);
            } else if (!_tokenSet_1.member(mo75LA(1))) {
                break;
            } else {
                matchNot(Typography.quote);
            }
        }
        int length4 = this.text.length();
        match(Typography.quote);
        this.text.setLength(length4);
        if (z) {
            token = makeToken(15);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mBIGSTRING(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match("<<");
        this.text.setLength(length2);
        if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 0 && mo75LA(2) <= 65534) {
            char LA = mo75LA(1);
            if (LA != '\n') {
                if (LA == '\r') {
                    int length3 = this.text.length();
                    match('\r');
                    this.text.setLength(length3);
                } else {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
            }
            int length4 = this.text.length();
            match('\n');
            this.text.setLength(length4);
            newline();
        } else if (mo75LA(1) < 0 || mo75LA(1) > 65534 || mo75LA(2) < 0 || mo75LA(2) > 65534) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        while (true) {
            if (mo75LA(1) == '>' && mo75LA(2) == '>') {
                break;
            }
            if (mo75LA(1) == '\r' && mo75LA(2) == '\n' && mo75LA(3) == '>' && mo75LA(4) == '>') {
                int length5 = this.text.length();
                match('\r');
                this.text.setLength(length5);
                int length6 = this.text.length();
                match('\n');
                this.text.setLength(length6);
                newline();
            } else if (mo75LA(1) == '\n' && mo75LA(2) >= 0 && mo75LA(2) <= 65534 && mo75LA(2) == '>' && mo75LA(3) == '>') {
                int length7 = this.text.length();
                match('\n');
                this.text.setLength(length7);
                newline();
            } else if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 0 && mo75LA(2) <= 65534) {
                char LA2 = mo75LA(1);
                if (LA2 != '\n') {
                    if (LA2 == '\r') {
                        match('\r');
                    } else {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                }
                match('\n');
                newline();
            } else if (mo75LA(1) == '\\' && mo75LA(2) == '>') {
                int length8 = this.text.length();
                match('\\');
                this.text.setLength(length8);
                match(Typography.greater);
            } else if (mo75LA(1) < 0 || mo75LA(1) > 65534 || mo75LA(2) < 0 || mo75LA(2) > 65534) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        int length9 = this.text.length();
        match(">>");
        this.text.setLength(length9);
        if (z) {
            token = makeToken(16);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mANONYMOUS_TEMPLATE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match('{');
        this.text.setLength(length2);
        while (mo75LA(1) != '}') {
            if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 0 && mo75LA(2) <= 65534) {
                char LA = mo75LA(1);
                if (LA != '\n') {
                    if (LA == '\r') {
                        match('\r');
                    } else {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                }
                match('\n');
                newline();
            } else if (mo75LA(1) == '\\' && mo75LA(2) == '}') {
                int length3 = this.text.length();
                match('\\');
                this.text.setLength(length3);
                match('}');
            } else if (mo75LA(1) < 0 || mo75LA(1) > 65534 || mo75LA(2) < 0 || mo75LA(2) > 65534) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        int length4 = this.text.length();
        match('}');
        this.text.setLength(length4);
        if (z) {
            token = makeToken(18);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mAT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('@');
        if (z) {
            token = makeToken(10);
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
            token = makeToken(12);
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
            token = makeToken(13);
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
            token = makeToken(19);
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
            token = makeToken(20);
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
            token = makeToken(8);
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
            token = makeToken(11);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mDEFINED_TO_BE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match("::=");
        if (z) {
            token = makeToken(14);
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
            token = makeToken(9);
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
            token = makeToken(6);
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
            token = makeToken(23);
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
            token = makeToken(17);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mOPTIONAL(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('?');
        if (z) {
            token = makeToken(24);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mSL_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        match("//");
        while (true) {
            BitSet bitSet = _tokenSet_2;
            if (!bitSet.member(mo75LA(1))) {
                break;
            } else {
                match(bitSet);
            }
        }
        if (mo75LA(1) == '\n' || mo75LA(1) == '\r') {
            char LA = mo75LA(1);
            if (LA != '\n') {
                if (LA == '\r') {
                    match('\r');
                } else {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
            }
            match('\n');
        }
        newline();
        this._returnToken = null;
    }

    public final void mML_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        match("/*");
        while (true) {
            if (mo75LA(1) != '*' || mo75LA(2) != '/') {
                if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 0 && mo75LA(2) <= 65534) {
                    char LA = mo75LA(1);
                    if (LA != '\n') {
                        if (LA == '\r') {
                            match('\r');
                        } else {
                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                        }
                    }
                    match('\n');
                    newline();
                } else if (mo75LA(1) < 0 || mo75LA(1) > 65534 || mo75LA(2) < 0 || mo75LA(2) > 65534) {
                    break;
                } else {
                    matchNot((char) 65535);
                }
            } else {
                break;
            }
        }
        match("*/");
        this._returnToken = null;
    }

    public final void mWS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        this.text.length();
        int i = 0;
        while (true) {
            char LA = mo75LA(1);
            if (LA == '\t') {
                match('\t');
            } else {
                if (LA != '\n') {
                    if (LA == '\f') {
                        match('\f');
                    } else if (LA != '\r') {
                        if (LA != ' ') {
                            if (i < 1) {
                                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                            }
                            this._returnToken = null;
                            return;
                        }
                        match(' ');
                    }
                }
                char LA2 = mo75LA(1);
                if (LA2 != '\n') {
                    if (LA2 == '\r') {
                        match('\r');
                    } else {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                }
                match('\n');
                newline();
            }
            i++;
        }
    }

    private static final long[] mk_tokenSet_0() {
        long[] jArr = new long[2048];
        jArr[0] = -17179869185L;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_1() {
        long[] jArr = new long[2048];
        jArr[0] = -17179869185L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_2() {
        long[] jArr = new long[2048];
        jArr[0] = -9217;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }
}
