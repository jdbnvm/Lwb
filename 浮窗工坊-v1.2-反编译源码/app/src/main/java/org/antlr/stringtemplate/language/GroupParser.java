package org.antlr.stringtemplate.language;

import antlr.LLkParser;
import antlr.NoViableAltException;
import antlr.ParserSharedInputState;
import antlr.RecognitionException;
import antlr.SemanticException;
import antlr.Token;
import antlr.TokenBuffer;
import antlr.TokenStream;
import antlr.TokenStreamException;
import antlr.collections.impl.BitSet;
import java.util.HashMap;
import java.util.Map;
import org.antlr.stringtemplate.StringTemplate;
import org.antlr.stringtemplate.StringTemplateGroup;

/* loaded from: classes3.dex */
public class GroupParser extends LLkParser implements GroupParserTokenTypes {
    public static final String[] _tokenNames = {"<0>", "EOF", "<2>", "NULL_TREE_LOOKAHEAD", "\"group\"", "ID", "COLON", "\"implements\"", "COMMA", "SEMI", "AT", "DOT", "LPAREN", "RPAREN", "DEFINED_TO_BE", "STRING", "BIGSTRING", "ASSIGN", "ANONYMOUS_TEMPLATE", "LBRACK", "RBRACK", "\"default\"", "STAR", "PLUS", "OPTIONAL", "SL_COMMENT", "ML_COMMENT", "WS"};
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    public static final BitSet _tokenSet_2 = new BitSet(mk_tokenSet_2());
    public static final BitSet _tokenSet_3 = new BitSet(mk_tokenSet_3());
    public static final BitSet _tokenSet_4 = new BitSet(mk_tokenSet_4());
    public static final BitSet _tokenSet_5 = new BitSet(mk_tokenSet_5());
    protected StringTemplateGroup group;

    @Override // antlr.Parser
    public void reportError(RecognitionException recognitionException) {
        StringTemplateGroup stringTemplateGroup = this.group;
        if (stringTemplateGroup != null) {
            stringTemplateGroup.error("template group parse error", recognitionException);
        } else {
            System.err.println(new StringBuffer("template group parse error: ").append(recognitionException).toString());
            recognitionException.printStackTrace(System.err);
        }
    }

    protected GroupParser(TokenBuffer tokenBuffer, int i) {
        super(tokenBuffer, i);
        this.tokenNames = _tokenNames;
    }

    public GroupParser(TokenBuffer tokenBuffer) {
        this(tokenBuffer, 3);
    }

    protected GroupParser(TokenStream tokenStream, int i) {
        super(tokenStream, i);
        this.tokenNames = _tokenNames;
    }

    public GroupParser(TokenStream tokenStream) {
        this(tokenStream, 3);
    }

    public GroupParser(ParserSharedInputState parserSharedInputState) {
        super(parserSharedInputState, 3);
        this.tokenNames = _tokenNames;
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x00de, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void group(StringTemplateGroup stringTemplateGroup) throws RecognitionException, TokenStreamException {
        this.group = stringTemplateGroup;
        try {
            match(4);
            Token LT = mo78LT(1);
            match(5);
            stringTemplateGroup.setName(LT.getText());
            int LA = mo77LA(1);
            if (LA == 6) {
                match(6);
                Token LT2 = mo78LT(1);
                match(5);
                stringTemplateGroup.setSuperGroup(LT2.getText());
            } else if (LA != 7 && LA != 9) {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
            int LA2 = mo77LA(1);
            if (LA2 == 7) {
                match(7);
                Token LT3 = mo78LT(1);
                match(5);
                stringTemplateGroup.implementInterface(LT3.getText());
                while (mo77LA(1) == 8) {
                    match(8);
                    Token LT4 = mo78LT(1);
                    match(5);
                    stringTemplateGroup.implementInterface(LT4.getText());
                }
            } else if (LA2 != 9) {
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
            match(9);
            int i = 0;
            while (true) {
                if ((mo77LA(1) == 5 || mo77LA(1) == 10) && ((mo77LA(2) == 5 || mo77LA(2) == 12 || mo77LA(2) == 14) && (mo77LA(3) == 5 || mo77LA(3) == 11 || mo77LA(3) == 13))) {
                    template(stringTemplateGroup);
                } else if (mo77LA(1) != 5 || mo77LA(2) != 14 || mo77LA(3) != 19) {
                    break;
                } else {
                    mapdef(stringTemplateGroup);
                }
                i++;
            }
            throw new NoViableAltException(mo78LT(1), getFilename());
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_0);
        }
    }

    public final void template(StringTemplateGroup stringTemplateGroup) throws RecognitionException, TokenStreamException {
        StringTemplate defineTemplate;
        boolean z;
        int line = mo78LT(1).getLine();
        try {
            if ((mo77LA(1) == 5 || mo77LA(1) == 10) && (mo77LA(2) == 5 || mo77LA(2) == 12)) {
                int LA = mo77LA(1);
                if (LA == 5) {
                    Token LT = mo78LT(1);
                    match(5);
                    String text = LT.getText();
                    if (stringTemplateGroup.isDefinedInThisGroup(text)) {
                        stringTemplateGroup.error(new StringBuffer("redefinition of template: ").append(text).toString());
                        defineTemplate = new StringTemplate();
                    } else {
                        defineTemplate = stringTemplateGroup.defineTemplate(text, null);
                    }
                } else if (LA == 10) {
                    match(10);
                    Token LT2 = mo78LT(1);
                    match(5);
                    match(11);
                    Token LT3 = mo78LT(1);
                    match(5);
                    if (stringTemplateGroup.isDefinedInThisGroup(stringTemplateGroup.getMangledRegionName(LT2.getText(), LT3.getText()))) {
                        stringTemplateGroup.error(new StringBuffer("group ").append(stringTemplateGroup.getName()).append(" line ").append(line).append(": redefinition of template region: @").append(LT2.getText()).append(".").append(LT3.getText()).toString());
                        defineTemplate = new StringTemplate();
                    } else {
                        StringTemplate lookupTemplate = stringTemplateGroup.lookupTemplate(LT2.getText());
                        if (lookupTemplate == null) {
                            stringTemplateGroup.error(new StringBuffer("group ").append(stringTemplateGroup.getName()).append(" line ").append(line).append(": reference to region within undefined template: ").append(LT2.getText()).toString());
                            z = true;
                        } else {
                            z = false;
                        }
                        if (!lookupTemplate.containsRegionName(LT3.getText())) {
                            stringTemplateGroup.error(new StringBuffer("group ").append(stringTemplateGroup.getName()).append(" line ").append(line).append(": template ").append(LT2.getText()).append(" has no region called ").append(LT3.getText()).toString());
                            z = true;
                        }
                        if (z) {
                            defineTemplate = new StringTemplate();
                        } else {
                            defineTemplate = stringTemplateGroup.defineRegionTemplate(LT2.getText(), LT3.getText(), (String) null, 3);
                        }
                    }
                } else {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                if (defineTemplate != null) {
                    defineTemplate.setGroupFileLine(line);
                }
                match(12);
                int LA2 = mo77LA(1);
                if (LA2 == 5) {
                    args(defineTemplate);
                } else if (LA2 == 13) {
                    defineTemplate.defineEmptyFormalArgumentList();
                } else {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                match(13);
                match(14);
                int LA3 = mo77LA(1);
                if (LA3 == 15) {
                    Token LT4 = mo78LT(1);
                    match(15);
                    defineTemplate.setTemplate(LT4.getText());
                    return;
                } else {
                    if (LA3 == 16) {
                        Token LT5 = mo78LT(1);
                        match(16);
                        defineTemplate.setTemplate(LT5.getText());
                        return;
                    }
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
            }
            if (mo77LA(1) == 5 && mo77LA(2) == 14) {
                Token LT6 = mo78LT(1);
                match(5);
                match(14);
                Token LT7 = mo78LT(1);
                match(5);
                stringTemplateGroup.defineTemplateAlias(LT6.getText(), LT7.getText());
                return;
            }
            throw new NoViableAltException(mo78LT(1), getFilename());
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_1);
        }
    }

    public final void mapdef(StringTemplateGroup stringTemplateGroup) throws RecognitionException, TokenStreamException {
        try {
            Token LT = mo78LT(1);
            match(5);
            match(14);
            Map map = map();
            if (stringTemplateGroup.getMap(LT.getText()) != null) {
                stringTemplateGroup.error(new StringBuffer("redefinition of map: ").append(LT.getText()).toString());
            } else if (stringTemplateGroup.isDefinedInThisGroup(LT.getText())) {
                stringTemplateGroup.error(new StringBuffer("redefinition of template as map: ").append(LT.getText()).toString());
            } else {
                stringTemplateGroup.defineMap(LT.getText(), map);
            }
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_1);
        }
    }

    public final void args(StringTemplate stringTemplate) throws RecognitionException, TokenStreamException {
        try {
            arg(stringTemplate);
            while (mo77LA(1) == 8) {
                match(8);
                arg(stringTemplate);
            }
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_2);
        }
    }

    public final void arg(StringTemplate stringTemplate) throws RecognitionException, TokenStreamException {
        StringTemplate stringTemplate2;
        try {
            Token LT = mo78LT(1);
            match(5);
            if (mo77LA(1) == 17 && mo77LA(2) == 15) {
                match(17);
                Token LT2 = mo78LT(1);
                match(15);
                stringTemplate2 = new StringTemplate("$_val_$");
                stringTemplate2.setAttribute("_val_", LT2.getText());
                stringTemplate2.defineFormalArgument("_val_");
                stringTemplate2.setName(new StringBuffer("<").append(stringTemplate.getName()).append("'s arg ").append(LT.getText()).append(" default value subtemplate>").toString());
            } else if (mo77LA(1) == 17 && mo77LA(2) == 18) {
                match(17);
                Token LT3 = mo78LT(1);
                match(18);
                stringTemplate2 = new StringTemplate(stringTemplate.getGroup(), LT3.getText());
                stringTemplate2.setName(new StringBuffer("<").append(stringTemplate.getName()).append("'s arg ").append(LT.getText()).append(" default value subtemplate>").toString());
            } else {
                if (mo77LA(1) != 8 && mo77LA(1) != 13) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                stringTemplate2 = null;
            }
            stringTemplate.defineFormalArgument(LT.getText(), stringTemplate2);
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_3);
        }
    }

    public final Map map() throws RecognitionException, TokenStreamException {
        HashMap hashMap = new HashMap();
        try {
            match(19);
            mapPairs(hashMap);
            match(20);
            return hashMap;
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_1);
            return hashMap;
        }
    }

    public final void mapPairs(Map map) throws RecognitionException, TokenStreamException {
        try {
            int LA = mo77LA(1);
            if (LA != 15) {
                if (LA == 21) {
                    defaultValuePair(map);
                    return;
                }
                throw new NoViableAltException(mo78LT(1), getFilename());
            }
            keyValuePair(map);
            while (mo77LA(1) == 8 && mo77LA(2) == 15) {
                match(8);
                keyValuePair(map);
            }
            int LA2 = mo77LA(1);
            if (LA2 != 8) {
                if (LA2 != 20) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
            } else {
                match(8);
                defaultValuePair(map);
            }
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_4);
        }
    }

    public final void keyValuePair(Map map) throws RecognitionException, TokenStreamException {
        try {
            Token LT = mo78LT(1);
            match(15);
            match(6);
            map.put(LT.getText(), keyValue());
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_5);
        }
    }

    public final void defaultValuePair(Map map) throws RecognitionException, TokenStreamException {
        try {
            match(21);
            match(6);
            map.put(ASTExpr.DEFAULT_MAP_VALUE_NAME, keyValue());
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_4);
        }
    }

    public final StringTemplate keyValue() throws RecognitionException, TokenStreamException {
        try {
            int LA = mo77LA(1);
            if (LA == 5) {
                Token LT = mo78LT(1);
                match(5);
                if (!LT.getText().equals(ASTExpr.DEFAULT_MAP_KEY_NAME)) {
                    throw new SemanticException("k.getText().equals(\"key\")");
                }
                return ASTExpr.MAP_KEY_VALUE;
            }
            if (LA == 8 || LA == 20) {
                return null;
            }
            if (LA == 15) {
                Token LT2 = mo78LT(1);
                match(15);
                return new StringTemplate(this.group, LT2.getText());
            }
            if (LA == 16) {
                Token LT3 = mo78LT(1);
                match(16);
                return new StringTemplate(this.group, LT3.getText());
            }
            throw new NoViableAltException(mo78LT(1), getFilename());
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_5);
            return null;
        }
    }

    private static final long[] mk_tokenSet_0() {
        return new long[]{2, 0};
    }

    private static final long[] mk_tokenSet_1() {
        return new long[]{1058, 0};
    }

    private static final long[] mk_tokenSet_2() {
        return new long[]{8192, 0};
    }

    private static final long[] mk_tokenSet_3() {
        return new long[]{8448, 0};
    }

    private static final long[] mk_tokenSet_4() {
        return new long[]{1048576, 0};
    }

    private static final long[] mk_tokenSet_5() {
        return new long[]{1048832, 0};
    }
}
