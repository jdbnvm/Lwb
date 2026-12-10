package org.antlr.stringtemplate.language;

import antlr.RecognitionException;
import antlr.collections.AST;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import org.antlr.stringtemplate.StringTemplate;
import org.antlr.stringtemplate.StringTemplateWriter;

/* loaded from: classes3.dex */
public class ConditionalExpr extends ASTExpr {
    List elseIfSubtemplates;
    StringTemplate elseSubtemplate;
    StringTemplate subtemplate;

    protected static class ElseIfClauseData {
        ASTExpr expr;

        /* renamed from: st */
        StringTemplate f396st;

        protected ElseIfClauseData() {
        }
    }

    public ConditionalExpr(StringTemplate stringTemplate, AST ast) {
        super(stringTemplate, ast, null);
        this.subtemplate = null;
        this.elseIfSubtemplates = null;
        this.elseSubtemplate = null;
    }

    public void setSubtemplate(StringTemplate stringTemplate) {
        this.subtemplate = stringTemplate;
    }

    public void addElseIfSubtemplate(ASTExpr aSTExpr, StringTemplate stringTemplate) {
        if (this.elseIfSubtemplates == null) {
            this.elseIfSubtemplates = new ArrayList();
        }
        this.elseIfSubtemplates.add(new ElseIfClauseData(aSTExpr, stringTemplate) { // from class: org.antlr.stringtemplate.language.ConditionalExpr.1
            private final /* synthetic */ ASTExpr val$conditionalTree;
            private final /* synthetic */ StringTemplate val$subtemplate;

            {
                this.val$conditionalTree = aSTExpr;
                this.val$subtemplate = stringTemplate;
                this.expr = aSTExpr;
                this.f396st = stringTemplate;
            }
        });
    }

    public StringTemplate getSubtemplate() {
        return this.subtemplate;
    }

    public StringTemplate getElseSubtemplate() {
        return this.elseSubtemplate;
    }

    public void setElseSubtemplate(StringTemplate stringTemplate) {
        this.elseSubtemplate = stringTemplate;
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0079 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0055 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // org.antlr.stringtemplate.language.ASTExpr, org.antlr.stringtemplate.language.Expr
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int write(StringTemplate stringTemplate, StringTemplateWriter stringTemplateWriter) throws IOException {
        int i;
        int write;
        int i2 = 0;
        if (this.exprTree != null && stringTemplate != null && stringTemplateWriter != null) {
            ActionEvaluator actionEvaluator = new ActionEvaluator(stringTemplate, this, stringTemplateWriter);
            try {
                if (actionEvaluator.ifCondition(this.exprTree.getFirstChild())) {
                    i = writeSubTemplate(stringTemplate, stringTemplateWriter, this.subtemplate);
                } else {
                    List list = this.elseIfSubtemplates;
                    if (list != null && list.size() > 0) {
                        for (int i3 = 0; i3 < this.elseIfSubtemplates.size(); i3++) {
                            ElseIfClauseData elseIfClauseData = (ElseIfClauseData) this.elseIfSubtemplates.get(i3);
                            if (actionEvaluator.ifCondition(elseIfClauseData.expr.exprTree)) {
                                writeSubTemplate(stringTemplate, stringTemplateWriter, elseIfClauseData.f396st);
                                i = 0;
                            }
                        }
                    }
                    i = 0;
                    if (i2 == 0) {
                        try {
                            StringTemplate stringTemplate2 = this.elseSubtemplate;
                            if (stringTemplate2 != null) {
                                StringTemplate instanceOf = stringTemplate2.getInstanceOf();
                                instanceOf.setEnclosingInstance(stringTemplate);
                                instanceOf.setGroup(stringTemplate.getGroup());
                                instanceOf.setNativeGroup(stringTemplate.getNativeGroup());
                                write = instanceOf.write(stringTemplateWriter);
                                if (i2 == 0) {
                                    try {
                                        if (this.elseSubtemplate == null) {
                                            return -1;
                                        }
                                    } catch (RecognitionException e) {
                                        i2 = write;
                                        e = e;
                                        stringTemplate.error(new StringBuffer("can't evaluate tree: ").append(this.exprTree.toStringList()).toString(), e);
                                        return i2;
                                    }
                                }
                                return write;
                            }
                        } catch (RecognitionException e2) {
                            e = e2;
                            i2 = i;
                            stringTemplate.error(new StringBuffer("can't evaluate tree: ").append(this.exprTree.toStringList()).toString(), e);
                            return i2;
                        }
                    }
                    write = i;
                    if (i2 == 0) {
                    }
                    return write;
                }
                i2 = 1;
                if (i2 == 0) {
                }
                write = i;
                if (i2 == 0) {
                }
                return write;
            } catch (RecognitionException e3) {
                e = e3;
            }
        }
        return i2;
    }

    protected int writeSubTemplate(StringTemplate stringTemplate, StringTemplateWriter stringTemplateWriter, StringTemplate stringTemplate2) throws IOException {
        StringTemplate instanceOf = stringTemplate2.getInstanceOf();
        instanceOf.setEnclosingInstance(stringTemplate);
        instanceOf.setGroup(stringTemplate.getGroup());
        instanceOf.setNativeGroup(stringTemplate.getNativeGroup());
        return instanceOf.write(stringTemplateWriter);
    }
}
