package org.antlr.stringtemplate.language;

import antlr.CommonAST;
import org.antlr.stringtemplate.StringTemplate;

/* loaded from: classes3.dex */
public class StringTemplateAST extends CommonAST {

    /* renamed from: st */
    protected StringTemplate f402st = null;

    public StringTemplateAST() {
    }

    public StringTemplateAST(int i, String str) {
        setType(i);
        setText(str);
    }

    public StringTemplate getStringTemplate() {
        return this.f402st;
    }

    public void setStringTemplate(StringTemplate stringTemplate) {
        this.f402st = stringTemplate;
    }
}
