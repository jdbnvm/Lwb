package antlr.actions.python;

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
import antlr.Tool;
import antlr.collections.impl.BitSet;
import com.reandroid.json.HTTP;
import java.io.InputStream;
import java.io.Reader;
import java.io.StringReader;
import java.util.Hashtable;

/* loaded from: classes2.dex */
public class CodeLexer extends CharScanner implements CodeLexerTokenTypes, TokenStream {
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    private Tool antlrTool;
    protected int lineOffset;

    public CodeLexer(String str, String str2, int i, Tool tool) {
        this(new StringReader(str));
        setLine(i);
        setFilename(str2);
        this.antlrTool = tool;
    }

    public void setLineOffset(int i) {
        setLine(i);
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

    public CodeLexer(InputStream inputStream) {
        this(new ByteBuffer(inputStream));
    }

    public CodeLexer(Reader reader) {
        this(new CharBuffer(reader));
    }

    public CodeLexer(InputBuffer inputBuffer) {
        this(new LexerSharedInputState(inputBuffer));
    }

    public CodeLexer(LexerSharedInputState lexerSharedInputState) {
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
                    mACTION(true);
                    Token token = this._returnToken;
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
        while (mo75LA(1) >= 3 && mo75LA(1) <= 255) {
            mSTUFF(false);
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
        if (mo75LA(1) == '/' && (mo75LA(2) == '*' || mo75LA(2) == '/')) {
            mCOMMENT(false);
        } else if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
            match(HTTP.CRLF);
            newline();
        } else {
            if (mo75LA(1) == '/') {
                BitSet bitSet = _tokenSet_0;
                if (bitSet.member(mo75LA(2))) {
                    match('/');
                    match(bitSet);
                }
            }
            if (mo75LA(1) == '\r') {
                match('\r');
                newline();
            } else if (mo75LA(1) == '\n') {
                match('\n');
                newline();
            } else {
                BitSet bitSet2 = _tokenSet_1;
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
            token = makeToken(6);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mSL_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match("//");
        this.text.setLength(length2);
        this.text.append("#");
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
            token = makeToken(7);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    protected final void mML_COMMENT(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        Token token;
        int length = this.text.length();
        int length2 = this.text.length();
        match("/*");
        this.text.setLength(length2);
        this.text.append("#");
        while (true) {
            if (mo75LA(1) == '*' && mo75LA(2) == '/') {
                break;
            }
            if (mo75LA(1) == '\r' && mo75LA(2) == '\n') {
                match('\r');
                match('\n');
                int length3 = this.text.length();
                mIGNWS(false);
                this.text.setLength(length3);
                newline();
                this.text.append("# ");
            } else if (mo75LA(1) == '\r' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                match('\r');
                int length4 = this.text.length();
                mIGNWS(false);
                this.text.setLength(length4);
                newline();
                this.text.append("# ");
            } else if (mo75LA(1) == '\n' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                match('\n');
                int length5 = this.text.length();
                mIGNWS(false);
                this.text.setLength(length5);
                newline();
                this.text.append("# ");
            } else if (mo75LA(1) < 3 || mo75LA(1) > 255 || mo75LA(2) < 3 || mo75LA(2) > 255) {
                break;
            } else {
                matchNot((char) 65535);
            }
        }
        this.text.append("\n");
        int length6 = this.text.length();
        match("*/");
        this.text.setLength(length6);
        if (z) {
            token = makeToken(9);
            token.setText(new String(this.text.getBuffer(), length, this.text.length() - length));
        } else {
            token = null;
        }
        this._returnToken = token;
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x003d, code lost:
    
        r8 = makeToken(8);
        r8.setText(new java.lang.String(r7.text.getBuffer(), r0, r7.text.length() - r0));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final void mIGNWS(boolean z) throws RecognitionException, CharStreamException, TokenStreamException {
        int length = this.text.length();
        while (true) {
            if (mo75LA(1) == ' ' && mo75LA(2) >= 3 && mo75LA(2) <= 255) {
                match(' ');
            } else if (mo75LA(1) != '\t' || mo75LA(2) < 3 || mo75LA(2) > 255) {
                break;
            } else {
                match('\t');
            }
        }
        Token token = null;
        this._returnToken = token;
    }

    private static final long[] mk_tokenSet_0() {
        long[] jArr = new long[8];
        jArr[0] = -145135534866440L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }

    private static final long[] mk_tokenSet_1() {
        long[] jArr = new long[8];
        jArr[0] = -140737488364552L;
        for (int i = 1; i <= 3; i++) {
            jArr[i] = -1;
        }
        return jArr;
    }
}
