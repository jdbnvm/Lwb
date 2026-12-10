package org.antlr.stringtemplate.language;

import antlr.LLkParser;
import antlr.NoViableAltException;
import antlr.ParserSharedInputState;
import antlr.RecognitionException;
import antlr.Token;
import antlr.TokenBuffer;
import antlr.TokenStream;
import antlr.TokenStreamException;
import antlr.collections.impl.BitSet;
import org.antlr.stringtemplate.StringTemplate;
import org.antlr.stringtemplate.StringTemplateGroup;

/* loaded from: classes3.dex */
public class TemplateParser extends LLkParser implements TemplateParserTokenTypes {
    public static final String[] _tokenNames = {"<0>", "EOF", "<2>", "NULL_TREE_LOOKAHEAD", "LITERAL", "NEWLINE", "ACTION", "IF", "ELSEIF", "ELSE", "ENDIF", "REGION_REF", "REGION_DEF", "EXPR", "TEMPLATE", "IF_EXPR", "ESC_CHAR", "ESC", "HEX", "SUBTEMPLATE", "NESTED_PARENS", "INDENT", "COMMENT", "LINE_BREAK"};
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    public static final BitSet _tokenSet_1 = new BitSet(mk_tokenSet_1());
    protected StringTemplate self;

    @Override // antlr.Parser
    public void reportError(RecognitionException recognitionException) {
        StringTemplateGroup group = this.self.getGroup();
        StringTemplateGroup stringTemplateGroup = StringTemplate.defaultGroup;
        StringTemplate stringTemplate = this.self;
        if (group == stringTemplateGroup) {
            stringTemplate.error(new StringBuffer("template parse error; template context is ").append(this.self.getEnclosingInstanceStackString()).toString(), recognitionException);
        } else {
            stringTemplate.error(new StringBuffer("template parse error in group ").append(this.self.getGroup().getName()).append(" line ").append(this.self.getGroupFileLine()).append("; template context is ").append(this.self.getEnclosingInstanceStackString()).toString(), recognitionException);
        }
    }

    protected TemplateParser(TokenBuffer tokenBuffer, int i) {
        super(tokenBuffer, i);
        this.tokenNames = _tokenNames;
    }

    public TemplateParser(TokenBuffer tokenBuffer) {
        this(tokenBuffer, 1);
    }

    protected TemplateParser(TokenStream tokenStream, int i) {
        super(tokenStream, i);
        this.tokenNames = _tokenNames;
    }

    public TemplateParser(TokenStream tokenStream) {
        this(tokenStream, 1);
    }

    public TemplateParser(ParserSharedInputState parserSharedInputState) {
        super(parserSharedInputState, 1);
        this.tokenNames = _tokenNames;
    }

    public final void template(StringTemplate stringTemplate) throws RecognitionException, TokenStreamException {
        this.self = stringTemplate;
        while (true) {
            try {
                int LA = mo77LA(1);
                if (LA == 4) {
                    Token LT = mo78LT(1);
                    match(4);
                    stringTemplate.addChunk(new StringRef(stringTemplate, LT.getText()));
                } else if (LA == 5) {
                    Token LT2 = mo78LT(1);
                    match(5);
                    if (mo77LA(1) != 9 && mo77LA(1) != 10) {
                        stringTemplate.addChunk(new NewlineRef(stringTemplate, LT2.getText()));
                    }
                } else if (LA != 6 && LA != 7 && LA != 11 && LA != 12) {
                    return;
                } else {
                    action(stringTemplate);
                }
            } catch (RecognitionException e) {
                reportError(e);
                recover(e, _tokenSet_0);
                return;
            }
        }
    }

    public final void action(StringTemplate stringTemplate) throws RecognitionException, TokenStreamException {
        boolean z = true;
        try {
            int LA = mo77LA(1);
            if (LA == 6) {
                Token LT = mo78LT(1);
                match(6);
                String indentation = ((ChunkToken) LT).getIndentation();
                ASTExpr parseAction = stringTemplate.parseAction(LT.getText());
                parseAction.setIndentation(indentation);
                stringTemplate.addChunk(parseAction);
                return;
            }
            String str = null;
            if (LA == 7) {
                Token LT2 = mo78LT(1);
                match(7);
                ConditionalExpr conditionalExpr = (ConditionalExpr) stringTemplate.parseAction(LT2.getText());
                StringTemplate stringTemplate2 = new StringTemplate(stringTemplate.getGroup(), (String) null);
                stringTemplate2.setEnclosingInstance(stringTemplate);
                stringTemplate2.setName(new StringBuffer().append(LT2.getText()).append("_subtemplate").toString());
                stringTemplate.addChunk(conditionalExpr);
                template(stringTemplate2);
                if (conditionalExpr != null) {
                    conditionalExpr.setSubtemplate(stringTemplate2);
                }
                while (mo77LA(1) == 8) {
                    Token LT3 = mo78LT(1);
                    match(8);
                    ASTExpr parseAction2 = stringTemplate.parseAction(LT3.getText());
                    StringTemplate stringTemplate3 = new StringTemplate(stringTemplate.getGroup(), (String) null);
                    stringTemplate3.setEnclosingInstance(stringTemplate);
                    stringTemplate3.setName(new StringBuffer().append(LT3.getText()).append("_subtemplate").toString());
                    template(stringTemplate3);
                    if (conditionalExpr != null) {
                        conditionalExpr.addElseIfSubtemplate(parseAction2, stringTemplate3);
                    }
                }
                int LA2 = mo77LA(1);
                if (LA2 == 9) {
                    match(9);
                    StringTemplate stringTemplate4 = new StringTemplate(stringTemplate.getGroup(), (String) null);
                    stringTemplate4.setEnclosingInstance(stringTemplate);
                    stringTemplate4.setName("else_subtemplate");
                    template(stringTemplate4);
                    if (conditionalExpr != null) {
                        conditionalExpr.setElseSubtemplate(stringTemplate4);
                    }
                } else if (LA2 != 10) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                match(10);
                return;
            }
            boolean z2 = false;
            if (LA != 11) {
                if (LA != 12) {
                    throw new NoViableAltException(mo78LT(1), getFilename());
                }
                Token LT4 = mo78LT(1);
                match(12);
                String text = LT4.getText();
                int indexOf = text.indexOf("::=");
                if (indexOf < 1) {
                    stringTemplate.error("embedded region definition screwed up");
                    return;
                }
                StringTemplate defineRegionTemplate = stringTemplate.getGroup().defineRegionTemplate(stringTemplate, text.substring(0, indexOf), text.substring(indexOf + 3, text.length()), 2);
                String indentation2 = ((ChunkToken) LT4).getIndentation();
                ASTExpr parseAction3 = stringTemplate.parseAction(new StringBuffer().append(defineRegionTemplate.getName()).append("()").toString());
                parseAction3.setIndentation(indentation2);
                stringTemplate.addChunk(parseAction3);
                return;
            }
            Token LT5 = mo78LT(1);
            match(11);
            String text2 = LT5.getText();
            if (text2.startsWith("super.")) {
                String substring = text2.substring("super.".length(), text2.length());
                String unMangledTemplateName = stringTemplate.getGroup().getUnMangledTemplateName(stringTemplate.getName());
                StringTemplate lookupTemplate = stringTemplate.getGroup().lookupTemplate(unMangledTemplateName);
                if (lookupTemplate == null) {
                    stringTemplate.getGroup().error(new StringBuffer("reference to region within undefined template: ").append(unMangledTemplateName).toString());
                    z2 = true;
                }
                if (lookupTemplate.containsRegionName(substring)) {
                    str = new StringBuffer("super.").append(stringTemplate.getGroup().getMangledRegionName(unMangledTemplateName, substring)).toString();
                    z = z2;
                } else {
                    stringTemplate.getGroup().error(new StringBuffer("template ").append(unMangledTemplateName).append(" has no region called ").append(substring).toString());
                }
                z2 = z;
            } else {
                str = stringTemplate.getGroup().defineImplicitRegionTemplate(stringTemplate, text2).getName();
            }
            if (z2) {
                return;
            }
            String indentation3 = ((ChunkToken) LT5).getIndentation();
            ASTExpr parseAction4 = stringTemplate.parseAction(new StringBuffer().append(str).append("()").toString());
            parseAction4.setIndentation(indentation3);
            stringTemplate.addChunk(parseAction4);
        } catch (RecognitionException e) {
            reportError(e);
            recover(e, _tokenSet_1);
        }
    }

    private static final long[] mk_tokenSet_0() {
        return new long[]{1792, 0};
    }

    private static final long[] mk_tokenSet_1() {
        return new long[]{8176, 0};
    }
}
