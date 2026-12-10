package org.p017jf.smali;

import org.antlr.runtime.CharStream;
import org.antlr.runtime.Lexer;
import org.antlr.runtime.RecognizerSharedState;

/* loaded from: classes2.dex */
public interface LexerErrorInterface {
    int getNumberOfSyntaxErrors();

    public static abstract class ANTLRLexerWithErrorInterface extends Lexer implements LexerErrorInterface {
        public ANTLRLexerWithErrorInterface() {
        }

        public ANTLRLexerWithErrorInterface(CharStream charStream, RecognizerSharedState recognizerSharedState) {
            super(charStream, recognizerSharedState);
        }
    }
}
