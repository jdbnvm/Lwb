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

/* loaded from: classes2.dex */
public class InterfaceLexer extends CharScanner implements InterfaceParserTokenTypes, TokenStream {
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());

    public InterfaceLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public InterfaceLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public InterfaceLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public InterfaceLexer(LexerSharedInputState lexerSharedInputState) {
        super(lexerSharedInputState);
        this.caseSensitiveLiterals = true;
        setCaseSensitive(true);
        this.literals = new Hashtable();
        this.literals.put(new ANTLRHashString("interface", this), new Integer(4));
        this.literals.put(new ANTLRHashString("optional", this), new Integer(7));
    }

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
                    } else if (LA != ',') {
                        if (LA != '_') {
                            if (LA == '(') {
                                mLPAREN(true);
                                Token token2 = this._returnToken;
                            } else if (LA == ')') {
                                mRPAREN(true);
                                Token token3 = this._returnToken;
                            } else if (LA == ':') {
                                mCOLON(true);
                                Token token4 = this._returnToken;
                            } else if (LA == ';') {
                                mSEMI(true);
                                Token token5 = this._returnToken;
                            } else {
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
                                                    Token token6 = this._returnToken;
                                                    break;
                                                } else if (mo75LA(1) == '/' && mo75LA(2) == '*') {
                                                    mML_COMMENT(true);
                                                    Token token7 = this._returnToken;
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
                                        Token token8 = this._returnToken;
                                        break;
                                }
                            }
                        }
                        mID(true);
                        Token token82 = this._returnToken;
                    } else {
                        mCOMMA(true);
                        Token token9 = this._returnToken;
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
        this._returnToken.setType(testLiteralsTable(this._returnToken.getType()));
        return this._returnToken;
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:0x0046, code lost:
    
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
            default: goto L30;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0071, code lost:
    
        matchRange('A', 'Z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0049, code lost:
    
        switch(r2) {
            case 97: goto L20;
            case 98: goto L20;
            case 99: goto L20;
            case 100: goto L20;
            case 101: goto L20;
            case 102: goto L20;
            case 103: goto L20;
            case 104: goto L20;
            case 105: goto L20;
            case 106: goto L20;
            case 107: goto L20;
            case 108: goto L20;
            case 109: goto L20;
            case 110: goto L20;
            case 111: goto L20;
            case 112: goto L20;
            case 113: goto L20;
            case 114: goto L20;
            case 115: goto L20;
            case 116: goto L20;
            case 117: goto L20;
            case 118: goto L20;
            case 119: goto L20;
            case 120: goto L20;
            case 121: goto L20;
            case 122: goto L20;
            default: goto L28;
        };
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x006d, code lost:
    
        matchRange('a', 'z');
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x004c, code lost:
    
        if (r10 == false) goto L17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x004e, code lost:
    
        r10 = makeToken(5);
        r10.setText(new java.lang.String(r9.text.getBuffer(), r0, r9.text.length() - r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x006a, code lost:
    
        r9._returnToken = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x006c, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0069, code lost:
    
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

    public final void mLPAREN(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('(');
        if (z) {
            token = makeToken(8);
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
            token = makeToken(9);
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
            token = makeToken(10);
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
            token = makeToken(6);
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
            token = makeToken(11);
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
            BitSet bitSet = _tokenSet_0;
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
        jArr[0] = -9217;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }
}
