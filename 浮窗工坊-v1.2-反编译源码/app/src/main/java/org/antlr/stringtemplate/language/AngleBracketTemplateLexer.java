package org.antlr.stringtemplate.language;

import androidx.core.view.InputDeviceCompat;
import antlr.ByteBuffer;
import antlr.CharBuffer;
import antlr.CharScanner;
import antlr.CharStreamException;
import antlr.CharStreamIOException;
import antlr.InputBuffer;
import antlr.LexerSharedInputState;
import antlr.NoViableAltForCharException;
import antlr.RecognitionException;
import antlr.SemanticException;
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
import org.antlr.stringtemplate.StringTemplate;

/* loaded from: classes3.dex */
public class AngleBracketTemplateLexer extends CharScanner implements AngleBracketTemplateLexerTokenTypes, TokenStream {
    protected String currentIndent;
    protected StringTemplate self;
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

    public AngleBracketTemplateLexer(StringTemplate stringTemplate, Reader reader) {
        this(reader);
        this.self = stringTemplate;
    }

    @Override // antlr.CharScanner
    public void reportError(RecognitionException recognitionException) {
        this.self.error("<...> chunk lexer error", recognitionException);
    }

    protected boolean upcomingELSE(int i) throws CharStreamException {
        return mo75LA(i) == '<' && mo75LA(i + 1) == 'e' && mo75LA(i + 2) == 'l' && mo75LA(i + 3) == 's' && mo75LA(i + 4) == 'e' && mo75LA(i + 5) == '>';
    }

    protected boolean upcomingENDIF(int i) throws CharStreamException {
        return mo75LA(i) == '<' && mo75LA(i + 1) == 'e' && mo75LA(i + 2) == 'n' && mo75LA(i + 3) == 'd' && mo75LA(i + 4) == 'i' && mo75LA(i + 5) == 'f' && mo75LA(i + 6) == '>';
    }

    protected boolean upcomingAtEND(int i) throws CharStreamException {
        return mo75LA(i) == '<' && mo75LA(i + 1) == '@' && mo75LA(i + 2) == 'e' && mo75LA(i + 3) == 'n' && mo75LA(i + 4) == 'd' && mo75LA(i + 5) == '>';
    }

    protected boolean upcomingNewline(int i) throws CharStreamException {
        return (mo75LA(i) == '\r' && mo75LA(i + 1) == '\n') || mo75LA(i) == '\n';
    }

    public AngleBracketTemplateLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public AngleBracketTemplateLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public AngleBracketTemplateLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public AngleBracketTemplateLexer(LexerSharedInputState lexerSharedInputState) {
        super(lexerSharedInputState);
        this.currentIndent = null;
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
                    if (LA == '\n' || LA == '\r') {
                        mNEWLINE(true);
                        Token token = this._returnToken;
                    } else if (LA == '<') {
                        mACTION(true);
                        Token token2 = this._returnToken;
                    } else if (_tokenSet_0.member(mo75LA(1)) && mo75LA(1) != '\r' && mo75LA(1) != '\n') {
                        mLITERAL(true);
                        Token token3 = this._returnToken;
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
        this._returnToken.setType(testLiteralsTable(this._returnToken.getType()));
        return this._returnToken;
    }

    public final void mLITERAL(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        if (mo75LA(1) == '\r' || mo75LA(1) == '\n') {
            throw new SemanticException("LA(1)!='\\r'&&LA(1)!='\\n'");
        }
        int i = 0;
        while (true) {
            int length2 = this.text.length();
            int column = getColumn();
            if (mo75LA(1) == '\\' && mo75LA(2) == '<') {
                int length3 = this.text.length();
                match('\\');
                this.text.setLength(length3);
                match(Typography.less);
            } else if (mo75LA(1) == '\\' && mo75LA(2) == '>') {
                int length4 = this.text.length();
                match('\\');
                this.text.setLength(length4);
                match(Typography.greater);
            } else if (mo75LA(1) == '\\' && mo75LA(2) == '\\') {
                int length5 = this.text.length();
                match('\\');
                this.text.setLength(length5);
                match('\\');
            } else {
                if (mo75LA(1) == '\\') {
                    BitSet bitSet = _tokenSet_1;
                    if (bitSet.member(mo75LA(2))) {
                        match('\\');
                        match(bitSet);
                    }
                }
                token = null;
                if (mo75LA(1) == '\t' || mo75LA(1) == ' ') {
                    mINDENT(true);
                    Token token2 = this._returnToken;
                    if (column == 1 && mo75LA(1) == '<') {
                        this.currentIndent = token2.getText();
                        this.text.setLength(length2);
                    } else {
                        this.currentIndent = null;
                    }
                } else {
                    BitSet bitSet2 = _tokenSet_0;
                    if (!bitSet2.member(mo75LA(1))) {
                        break;
                    } else {
                        match(bitSet2);
                    }
                }
            }
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        int i2 = new String(this.text.getBuffer(), length, this.text.length() - length).length() == 0 ? -1 : 4;
        if (z && i2 != -1) {
            token = makeToken(i2);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    protected final void mINDENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (true) {
            if (mo75LA(1) == ' ') {
                match(' ');
            } else if (mo75LA(1) != '\t') {
                break;
            } else {
                match('\t');
            }
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(21);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    public final void mNEWLINE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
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
        Token token = null;
        this.currentIndent = null;
        if (z) {
            token = makeToken(5);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:120:0x027e, code lost:
    
        if (mo75LA(1) == '\r') goto L113;
     */
    /* JADX WARN: Code restructure failed: missing block: B:148:0x0329, code lost:
    
        if (mo75LA(1) == '\r') goto L141;
     */
    /* JADX WARN: Code restructure failed: missing block: B:174:0x03cb, code lost:
    
        if (mo75LA(1) == '\r') goto L168;
     */
    /* JADX WARN: Code restructure failed: missing block: B:223:0x054f, code lost:
    
        if (mo75LA(2) <= 65534) goto L232;
     */
    /* JADX WARN: Code restructure failed: missing block: B:242:0x0613, code lost:
    
        if (mo75LA(1) == '\n') goto L283;
     */
    /* JADX WARN: Code restructure failed: missing block: B:243:0x0615, code lost:
    
        r8 = '\r';
     */
    /* JADX WARN: Code restructure failed: missing block: B:244:0x061b, code lost:
    
        if (mo75LA(1) != '\r') goto L295;
     */
    /* JADX WARN: Code restructure failed: missing block: B:246:0x0675, code lost:
    
        if (mo75LA(1) < 1) goto L326;
     */
    /* JADX WARN: Code restructure failed: missing block: B:248:0x067e, code lost:
    
        if (mo75LA(1) > 65534) goto L326;
     */
    /* JADX WARN: Code restructure failed: missing block: B:250:0x0684, code lost:
    
        if (mo75LA(1) != '<') goto L304;
     */
    /* JADX WARN: Code restructure failed: missing block: B:252:0x068a, code lost:
    
        if (mo75LA(2) != '@') goto L304;
     */
    /* JADX WARN: Code restructure failed: missing block: B:253:0x068c, code lost:
    
        r2 = r16.text.length();
        match("<@end>");
        r16.text.setLength(r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:255:0x06d2, code lost:
    
        if (mo75LA(1) == '\n') goto L314;
     */
    /* JADX WARN: Code restructure failed: missing block: B:256:0x06d4, code lost:
    
        r5 = '\r';
     */
    /* JADX WARN: Code restructure failed: missing block: B:257:0x06da, code lost:
    
        if (mo75LA(1) != '\r') goto L323;
     */
    /* JADX WARN: Code restructure failed: missing block: B:258:0x0721, code lost:
    
        r2 = 12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:259:0x06df, code lost:
    
        if (r7 == false) goto L323;
     */
    /* JADX WARN: Code restructure failed: missing block: B:260:0x06e1, code lost:
    
        r2 = mo75LA(1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:261:0x06e5, code lost:
    
        if (r2 == '\n') goto L322;
     */
    /* JADX WARN: Code restructure failed: missing block: B:262:0x06e7, code lost:
    
        if (r2 != r5) goto L320;
     */
    /* JADX WARN: Code restructure failed: missing block: B:263:0x06e9, code lost:
    
        r2 = r16.text.length();
        match(r5);
        r16.text.setLength(r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:265:0x070d, code lost:
    
        throw new antlr.NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
     */
    /* JADX WARN: Code restructure failed: missing block: B:266:0x070e, code lost:
    
        r2 = r16.text.length();
        match('\n');
        r16.text.setLength(r2);
        newline();
     */
    /* JADX WARN: Code restructure failed: missing block: B:267:0x06dd, code lost:
    
        r5 = '\r';
     */
    /* JADX WARN: Code restructure failed: missing block: B:269:0x06a1, code lost:
    
        if (mo75LA(1) < 1) goto L324;
     */
    /* JADX WARN: Code restructure failed: missing block: B:271:0x06aa, code lost:
    
        if (mo75LA(1) > 65534) goto L324;
     */
    /* JADX WARN: Code restructure failed: missing block: B:272:0x06ac, code lost:
    
        matchNot(65535);
        r16.self.error(new java.lang.StringBuffer("missing region ").append(r2).append(" <@end> tag").toString());
     */
    /* JADX WARN: Code restructure failed: missing block: B:274:0x073a, code lost:
    
        throw new antlr.NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
     */
    /* JADX WARN: Code restructure failed: missing block: B:276:0x0750, code lost:
    
        throw new antlr.NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
     */
    /* JADX WARN: Code restructure failed: missing block: B:278:0x0624, code lost:
    
        if (mo75LA(2) < 1) goto L295;
     */
    /* JADX WARN: Code restructure failed: missing block: B:280:0x062d, code lost:
    
        if (mo75LA(2) > 65534) goto L295;
     */
    /* JADX WARN: Code restructure failed: missing block: B:281:0x062f, code lost:
    
        r4 = mo75LA(1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:282:0x0633, code lost:
    
        if (r4 == '\n') goto L294;
     */
    /* JADX WARN: Code restructure failed: missing block: B:283:0x0635, code lost:
    
        if (r4 != r8) goto L292;
     */
    /* JADX WARN: Code restructure failed: missing block: B:284:0x0637, code lost:
    
        r4 = r16.text.length();
        match(r8);
        r16.text.setLength(r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:286:0x065b, code lost:
    
        throw new antlr.NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
     */
    /* JADX WARN: Code restructure failed: missing block: B:287:0x065c, code lost:
    
        r4 = r16.text.length();
        match('\n');
        r16.text.setLength(r4);
        newline();
        r7 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:288:0x061e, code lost:
    
        r8 = '\r';
     */
    /* JADX WARN: Code restructure failed: missing block: B:294:0x058b, code lost:
    
        if (mo75LA(1) == '\r') goto L253;
     */
    /* JADX WARN: Code restructure failed: missing block: B:87:0x01ad, code lost:
    
        if (mo75LA(1) == '\r') goto L81;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void mACTION(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int i;
        char c;
        char c2;
        int length = this.text.length();
        int column = getColumn();
        int i2 = 4;
        Token token = null;
        if (mo75LA(1) == '<' && mo75LA(2) == '\\' && mo75LA(3) == '\\' && mo75LA(4) == '>' && _tokenSet_2.member(mo75LA(5))) {
            mLINE_BREAK(false);
        } else {
            if (mo75LA(1) == '<' && mo75LA(2) == '\\' && _tokenSet_3.member(mo75LA(3)) && _tokenSet_4.member(mo75LA(4))) {
                StringBuffer stringBuffer = new StringBuffer();
                int length2 = this.text.length();
                match(Typography.less);
                this.text.setLength(length2);
                int i3 = 0;
                while (mo75LA(1) == '\\') {
                    stringBuffer.append(mESC_CHAR(false));
                    i3++;
                }
                if (i3 < 1) {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                int length3 = this.text.length();
                match(Typography.greater);
                this.text.setLength(length3);
                this.text.setLength(length);
                this.text.append(stringBuffer.toString());
            } else if (mo75LA(1) == '<' && mo75LA(2) == '!' && mo75LA(3) >= 1 && mo75LA(3) <= 65534 && mo75LA(4) >= 1 && mo75LA(4) <= 65534) {
                mCOMMENT(false);
            } else {
                if (mo75LA(1) == '<') {
                    BitSet bitSet = _tokenSet_5;
                    if (bitSet.member(mo75LA(2)) && mo75LA(3) >= 1 && mo75LA(3) <= 65534) {
                        if (mo75LA(1) == '<' && mo75LA(2) == 'i' && mo75LA(3) == 'f' && ((mo75LA(4) == ' ' || mo75LA(4) == '(') && _tokenSet_6.member(mo75LA(5)) && mo75LA(6) >= 1 && mo75LA(6) <= 65534 && mo75LA(7) >= 1 && mo75LA(7) <= 65534)) {
                            int length4 = this.text.length();
                            match(Typography.less);
                            this.text.setLength(length4);
                            match("if");
                            while (mo75LA(1) == ' ') {
                                int length5 = this.text.length();
                                match(' ');
                                this.text.setLength(length5);
                            }
                            match("(");
                            mIF_EXPR(false);
                            match(")");
                            int length6 = this.text.length();
                            match(Typography.greater);
                            this.text.setLength(length6);
                            char c3 = mo75LA(1) != '\n' ? '\r' : '\r';
                            char LA = mo75LA(1);
                            if (LA != '\n') {
                                if (LA == c3) {
                                    int length7 = this.text.length();
                                    match(c3);
                                    this.text.setLength(length7);
                                } else {
                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                }
                            }
                            int length8 = this.text.length();
                            match('\n');
                            this.text.setLength(length8);
                            newline();
                            i2 = 7;
                        } else {
                            if (mo75LA(1) == '<' && mo75LA(2) == 'e' && mo75LA(3) == 'l' && mo75LA(4) == 's' && mo75LA(5) == 'e' && mo75LA(6) == 'i' && mo75LA(7) == 'f') {
                                int length9 = this.text.length();
                                match(Typography.less);
                                this.text.setLength(length9);
                                match("elseif");
                                while (mo75LA(1) == ' ') {
                                    int length10 = this.text.length();
                                    match(' ');
                                    this.text.setLength(length10);
                                }
                                match("(");
                                mIF_EXPR(false);
                                match(")");
                                int length11 = this.text.length();
                                match(Typography.greater);
                                this.text.setLength(length11);
                                char c4 = mo75LA(1) != '\n' ? '\r' : '\r';
                                char LA2 = mo75LA(1);
                                if (LA2 != '\n') {
                                    if (LA2 == c4) {
                                        int length12 = this.text.length();
                                        match(c4);
                                        this.text.setLength(length12);
                                    } else {
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                    }
                                }
                                int length13 = this.text.length();
                                match('\n');
                                this.text.setLength(length13);
                                newline();
                                i = 8;
                            } else if (mo75LA(1) == '<' && mo75LA(2) == 'e' && mo75LA(3) == 'n' && mo75LA(4) == 'd' && mo75LA(5) == 'i' && mo75LA(6) == 'f' && mo75LA(7) == '>') {
                                int length14 = this.text.length();
                                match(Typography.less);
                                this.text.setLength(length14);
                                match("endif");
                                int length15 = this.text.length();
                                match(Typography.greater);
                                this.text.setLength(length15);
                                char c5 = mo75LA(1) != '\n' ? '\r' : '\r';
                                if (column == 1) {
                                    char LA3 = mo75LA(1);
                                    if (LA3 != '\n') {
                                        if (LA3 == c5) {
                                            int length16 = this.text.length();
                                            match(c5);
                                            this.text.setLength(length16);
                                        } else {
                                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                        }
                                    }
                                    int length17 = this.text.length();
                                    match('\n');
                                    this.text.setLength(length17);
                                    newline();
                                }
                                i2 = 10;
                            } else if (mo75LA(1) == '<' && mo75LA(2) == 'e' && mo75LA(3) == 'l' && mo75LA(4) == 's' && mo75LA(5) == 'e' && mo75LA(6) == '>') {
                                int length18 = this.text.length();
                                match(Typography.less);
                                this.text.setLength(length18);
                                match("else");
                                int length19 = this.text.length();
                                match(Typography.greater);
                                this.text.setLength(length19);
                                char c6 = mo75LA(1) != '\n' ? '\r' : '\r';
                                char LA4 = mo75LA(1);
                                if (LA4 != '\n') {
                                    if (LA4 == c6) {
                                        int length20 = this.text.length();
                                        match(c6);
                                        this.text.setLength(length20);
                                    } else {
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                    }
                                }
                                int length21 = this.text.length();
                                match('\n');
                                this.text.setLength(length21);
                                newline();
                                i = 9;
                            } else if (mo75LA(1) == '<' && mo75LA(2) == '@' && _tokenSet_7.member(mo75LA(3)) && mo75LA(4) >= 1 && mo75LA(4) <= 65534 && mo75LA(5) >= 1 && mo75LA(5) <= 65534 && mo75LA(6) >= 1 && mo75LA(6) <= 65534) {
                                int length22 = this.text.length();
                                match(Typography.less);
                                this.text.setLength(length22);
                                int length23 = this.text.length();
                                match('@');
                                this.text.setLength(length23);
                                int i4 = 0;
                                while (true) {
                                    BitSet bitSet2 = _tokenSet_7;
                                    if (!bitSet2.member(mo75LA(1))) {
                                        break;
                                    }
                                    match(bitSet2);
                                    i4++;
                                }
                                if (i4 < 1) {
                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                }
                                char LA5 = mo75LA(1);
                                if (LA5 != '(') {
                                    if (LA5 == '>') {
                                        int length24 = this.text.length();
                                        match(Typography.greater);
                                        this.text.setLength(length24);
                                        String str = new String(this.text.getBuffer(), length, this.text.length() - length);
                                        this.text.setLength(length);
                                        this.text.append(str.concat("::="));
                                        if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 1 && mo75LA(2) <= 65534 && mo75LA(3) >= 1 && mo75LA(3) <= 65534) {
                                            char LA6 = mo75LA(1);
                                            if (LA6 != '\n') {
                                                if (LA6 == '\r') {
                                                    int length25 = this.text.length();
                                                    match('\r');
                                                    this.text.setLength(length25);
                                                } else {
                                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                                }
                                            }
                                            int length26 = this.text.length();
                                            match('\n');
                                            this.text.setLength(length26);
                                            newline();
                                            c = 65534;
                                        } else {
                                            if (mo75LA(1) >= 1) {
                                                c = 65534;
                                                if (mo75LA(1) <= 65534) {
                                                    if (mo75LA(2) >= 1) {
                                                    }
                                                }
                                            }
                                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                        }
                                        int i5 = 0;
                                        boolean z2 = false;
                                        while (mo75LA(1) >= 1 && mo75LA(1) <= c && mo75LA(2) >= 1 && mo75LA(2) <= c && !upcomingAtEND(1) && (!upcomingNewline(1) || !upcomingAtEND(2))) {
                                            char c7 = mo75LA(1) != '\n' ? '\r' : '\r';
                                            if (mo75LA(2) >= 1 && mo75LA(2) <= 65534) {
                                                char LA7 = mo75LA(1);
                                                if (LA7 == '\n') {
                                                    c2 = '\n';
                                                } else if (LA7 == c7) {
                                                    match(c7);
                                                    c2 = '\n';
                                                } else {
                                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                                }
                                                match(c2);
                                                newline();
                                                z2 = true;
                                                i5++;
                                                c = 65534;
                                            }
                                            if (mo75LA(1) >= 1 && mo75LA(1) <= 65534 && mo75LA(2) >= 1 && mo75LA(2) <= 65534) {
                                                matchNot((char) 65535);
                                                z2 = false;
                                                i5++;
                                                c = 65534;
                                            } else {
                                                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                            }
                                        }
                                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                    }
                                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                                }
                                int length27 = this.text.length();
                                match("()");
                                this.text.setLength(length27);
                                int length28 = this.text.length();
                                match(Typography.greater);
                                this.text.setLength(length28);
                                i = 11;
                            } else if (mo75LA(1) == '<' && bitSet.member(mo75LA(2)) && mo75LA(3) >= 1 && mo75LA(3) <= 65534) {
                                int length29 = this.text.length();
                                match(Typography.less);
                                this.text.setLength(length29);
                                mEXPR(false);
                                int length30 = this.text.length();
                                match(Typography.greater);
                                this.text.setLength(length30);
                                i2 = 6;
                            } else {
                                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                            }
                            i2 = i;
                        }
                        token = new ChunkToken(i2, new String(this.text.getBuffer(), length, this.text.length() - length), this.currentIndent);
                    }
                }
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            if (z && token == null && i2 != -1) {
                token = makeToken(i2);
                token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
            }
            this._returnToken = token;
        }
        i2 = -1;
        if (z) {
            token = makeToken(i2);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        }
        this._returnToken = token;
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x0040  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0073  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x008f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mLINE_BREAK(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        char LA;
        Token token;
        int length = this.text.length();
        match("<\\\\>");
        char LA2 = mo75LA(1);
        if (LA2 != '\t') {
            if (LA2 != '\n' && LA2 != '\r') {
                if (LA2 != ' ') {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
            }
            LA = mo75LA(1);
            if (LA != '\n') {
                if (LA == '\r') {
                    match('\r');
                } else {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
            }
            match('\n');
            newline();
            if (mo75LA(1) != '\t' || mo75LA(1) == ' ') {
                mINDENT(false);
            }
            if (z) {
                token = null;
            } else {
                token = makeToken(23);
                token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
            }
            this._returnToken = token;
        }
        mINDENT(false);
        LA = mo75LA(1);
        if (LA != '\n') {
        }
        match('\n');
        newline();
        if (mo75LA(1) != '\t') {
        }
        mINDENT(false);
        if (z) {
        }
        this._returnToken = token;
    }

    protected final char mESC_CHAR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        char parseInt;
        Token token;
        int length = this.text.length();
        if (mo75LA(1) == '\\' && mo75LA(2) == 'n') {
            int length2 = this.text.length();
            match("\\n");
            this.text.setLength(length2);
            parseInt = '\n';
        } else if (mo75LA(1) == '\\' && mo75LA(2) == 'r') {
            int length3 = this.text.length();
            match("\\r");
            this.text.setLength(length3);
            parseInt = '\r';
        } else if (mo75LA(1) == '\\' && mo75LA(2) == 't') {
            int length4 = this.text.length();
            match("\\t");
            this.text.setLength(length4);
            parseInt = '\t';
        } else if (mo75LA(1) == '\\' && mo75LA(2) == ' ') {
            int length5 = this.text.length();
            match("\\ ");
            this.text.setLength(length5);
            parseInt = ' ';
        } else if (mo75LA(1) == '\\' && mo75LA(2) == 'u') {
            int length6 = this.text.length();
            match("\\u");
            this.text.setLength(length6);
            int length7 = this.text.length();
            mHEX(true);
            this.text.setLength(length7);
            Token token2 = this._returnToken;
            int length8 = this.text.length();
            mHEX(true);
            this.text.setLength(length8);
            Token token3 = this._returnToken;
            int length9 = this.text.length();
            mHEX(true);
            this.text.setLength(length9);
            Token token4 = this._returnToken;
            int length10 = this.text.length();
            mHEX(true);
            this.text.setLength(length10);
            parseInt = (char) Integer.parseInt(new StringBuffer().append(token2.getText()).append(token3.getText()).append(token4.getText()).append(this._returnToken.getText()).toString(), 16);
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(16);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
        return parseInt;
    }

    protected final void mCOMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int column = getColumn();
        match("<!");
        while (true) {
            if (mo75LA(1) != '!' || mo75LA(2) != '>') {
                if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 1 && mo75LA(2) <= 65534 && mo75LA(3) >= 1 && mo75LA(3) <= 65534) {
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
                } else if (mo75LA(1) < 1 || mo75LA(1) > 65534 || mo75LA(2) < 1 || mo75LA(2) > 65534 || mo75LA(3) < 1 || mo75LA(3) > 65534) {
                    break;
                } else {
                    matchNot((char) 65535);
                }
            } else {
                break;
            }
        }
        match("!>");
        if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && column == 1) {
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
        if (z) {
            token = makeToken(22);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mIF_EXPR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (true) {
            char LA = mo75LA(1);
            if (LA == '\n' || LA == '\r') {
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
            } else if (LA == '(') {
                mNESTED_PARENS(false);
            } else if (LA == '\\') {
                mESC(false);
            } else if (LA == '{') {
                mSUBTEMPLATE(false);
            } else {
                if (!_tokenSet_8.member(mo75LA(1))) {
                    if (i < 1) {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    if (z) {
                        token = makeToken(15);
                        token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
                    } else {
                        token = null;
                    }
                    this._returnToken = token;
                    return;
                }
                matchNot(')');
            }
            i++;
        }
    }

    protected final void mEXPR(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int i = 0;
        while (true) {
            char LA = mo75LA(1);
            if (LA == '\n' || LA == '\r') {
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
            } else if (LA == '\\') {
                mESC(false);
            } else if (LA == '{') {
                mSUBTEMPLATE(false);
            } else if ((mo75LA(1) == '+' || mo75LA(1) == '=') && (mo75LA(2) == '\"' || mo75LA(2) == '<')) {
                char LA3 = mo75LA(1);
                if (LA3 == '+') {
                    match('+');
                } else if (LA3 == '=') {
                    match('=');
                } else {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                mTEMPLATE(false);
            } else if ((mo75LA(1) == '+' || mo75LA(1) == '=') && mo75LA(2) == '{') {
                char LA4 = mo75LA(1);
                if (LA4 == '+') {
                    match('+');
                } else if (LA4 == '=') {
                    match('=');
                } else {
                    throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                }
                mSUBTEMPLATE(false);
            } else {
                if (mo75LA(1) == '+' || mo75LA(1) == '=') {
                    BitSet bitSet = _tokenSet_9;
                    if (bitSet.member(mo75LA(2))) {
                        char LA5 = mo75LA(1);
                        if (LA5 == '+') {
                            match('+');
                        } else if (LA5 == '=') {
                            match('=');
                        } else {
                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                        }
                        match(bitSet);
                    }
                }
                if (!_tokenSet_10.member(mo75LA(1))) {
                    if (i < 1) {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                    if (z) {
                        token = makeToken(13);
                        token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
                    } else {
                        token = null;
                    }
                    this._returnToken = token;
                    return;
                }
                matchNot(Typography.greater);
            }
            i++;
        }
    }

    protected final void mESC(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('\\');
        matchNot((char) 65535);
        if (z) {
            token = makeToken(17);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mSUBTEMPLATE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('{');
        while (true) {
            char LA = mo75LA(1);
            if (LA == '\\') {
                mESC(false);
            } else if (LA == '{') {
                mSUBTEMPLATE(false);
            } else if (!_tokenSet_11.member(mo75LA(1))) {
                break;
            } else {
                matchNot('}');
            }
        }
        match('}');
        if (z) {
            token = makeToken(19);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mTEMPLATE(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        char LA = mo75LA(1);
        if (LA == '\"') {
            match(Typography.quote);
            while (true) {
                if (mo75LA(1) == '\\') {
                    mESC(false);
                } else if (!_tokenSet_12.member(mo75LA(1))) {
                    break;
                } else {
                    matchNot(Typography.quote);
                }
            }
            match(Typography.quote);
        } else if (LA == '<') {
            match("<<");
            if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 1 && mo75LA(2) <= 65534 && mo75LA(3) >= 1 && mo75LA(3) <= 65534 && mo75LA(4) >= 1 && mo75LA(4) <= 65534) {
                char LA2 = mo75LA(1);
                if (LA2 != '\n') {
                    if (LA2 == '\r') {
                        int length2 = this.text.length();
                        match('\r');
                        this.text.setLength(length2);
                    } else {
                        throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                    }
                }
                int length3 = this.text.length();
                match('\n');
                this.text.setLength(length3);
                newline();
            } else if (mo75LA(1) < 1 || mo75LA(1) > 65534 || mo75LA(2) < 1 || mo75LA(2) > 65534 || mo75LA(3) < 1 || mo75LA(3) > 65534) {
                throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
            }
            while (true) {
                if (mo75LA(1) == '>' && mo75LA(2) == '>' && mo75LA(3) >= 1 && mo75LA(3) <= 65534) {
                    break;
                }
                if (mo75LA(1) == '\r' && mo75LA(2) == '\n' && mo75LA(3) >= 1 && mo75LA(3) <= 65534 && mo75LA(4) >= 1 && mo75LA(4) <= 65534 && mo75LA(5) >= 1 && mo75LA(5) <= 65534 && mo75LA(3) == '>' && mo75LA(4) == '>') {
                    int length4 = this.text.length();
                    match('\r');
                    this.text.setLength(length4);
                    int length5 = this.text.length();
                    match('\n');
                    this.text.setLength(length5);
                    newline();
                } else if (mo75LA(1) == '\n' && mo75LA(2) >= 1 && mo75LA(2) <= 65534 && mo75LA(3) >= 1 && mo75LA(3) <= 65534 && mo75LA(4) >= 1 && mo75LA(4) <= 65534 && mo75LA(2) == '>' && mo75LA(3) == '>') {
                    int length6 = this.text.length();
                    match('\n');
                    this.text.setLength(length6);
                    newline();
                } else if ((mo75LA(1) == '\n' || mo75LA(1) == '\r') && mo75LA(2) >= 1 && mo75LA(2) <= 65534 && mo75LA(3) >= 1 && mo75LA(3) <= 65534 && mo75LA(4) >= 1 && mo75LA(4) <= 65534) {
                    char LA3 = mo75LA(1);
                    if (LA3 != '\n') {
                        if (LA3 == '\r') {
                            match('\r');
                        } else {
                            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
                        }
                    }
                    match('\n');
                    newline();
                } else if (mo75LA(1) < 1 || mo75LA(1) > 65534 || mo75LA(2) < 1 || mo75LA(2) > 65534 || mo75LA(3) < 1 || mo75LA(3) > 65534 || mo75LA(4) < 1 || mo75LA(4) > 65534) {
                    break;
                } else {
                    matchNot((char) 65535);
                }
            }
            match(">>");
        } else {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        if (z) {
            token = makeToken(14);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mNESTED_PARENS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        match('(');
        int i = 0;
        while (true) {
            char LA = mo75LA(1);
            if (LA == '(') {
                mNESTED_PARENS(false);
            } else if (LA == '\\') {
                mESC(false);
            } else if (!_tokenSet_13.member(mo75LA(1))) {
                break;
            } else {
                matchNot(')');
            }
            i++;
        }
        if (i < 1) {
            throw new NoViableAltForCharException(mo75LA(1), getFilename(), getLine(), getColumn());
        }
        match(')');
        if (z) {
            token = makeToken(20);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mHEX(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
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
            token = makeToken(18);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    private static final long[] mk_tokenSet_0() {
        long[] jArr = new long[2048];
        jArr[0] = -1152921504606856194L;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_1() {
        long[] jArr = new long[2048];
        jArr[0] = -5764607523034234882L;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_2() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 4294977024L;
        return jArr;
    }

    private static final long[] mk_tokenSet_3() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 4294967296L;
        jArr[1] = 14707067533131776L;
        return jArr;
    }

    private static final long[] mk_tokenSet_4() {
        long[] jArr = new long[InputDeviceCompat.SOURCE_GAMEPAD];
        jArr[0] = 4899634919602388992L;
        jArr[1] = 541434314878L;
        return jArr;
    }

    private static final long[] mk_tokenSet_5() {
        long[] jArr = new long[2048];
        jArr[0] = -4611686018427387906L;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_6() {
        long[] jArr = new long[2048];
        jArr[0] = -2199023255554L;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_7() {
        long[] jArr = new long[2048];
        jArr[0] = -4611687117939015682L;
        for (int i = 1; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_8() {
        long[] jArr = new long[2048];
        jArr[0] = -3298534892546L;
        jArr[1] = -576460752571858945L;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_9() {
        long[] jArr = new long[2048];
        jArr[0] = -1152921521786716162L;
        jArr[1] = -576460752303423489L;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_10() {
        long[] jArr = new long[2048];
        jArr[0] = -6917537823734113282L;
        jArr[1] = -576460752571858945L;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_11() {
        long[] jArr = new long[2048];
        jArr[0] = -2;
        jArr[1] = -2882303761785552897L;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_12() {
        long[] jArr = new long[2048];
        jArr[0] = -17179869186L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }

    private static final long[] mk_tokenSet_13() {
        long[] jArr = new long[2048];
        jArr[0] = -3298534883330L;
        jArr[1] = -268435457;
        for (int i = 2; i <= 1022; i++) {
            jArr[i] = -1;
        }
        jArr[1023] = Long.MAX_VALUE;
        return jArr;
    }
}
