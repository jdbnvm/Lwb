package com.reandroid.xml;

import java.io.IOException;

/* loaded from: classes2.dex */
public class StyleText extends XMLText {
    @Override // com.reandroid.xml.XMLText
    public boolean isIndent() {
        return false;
    }

    public StyleText() {
        super("");
    }

    void writeStyledText(Appendable appendable) throws IOException {
        appendable.append(getText(false));
    }

    @Override // com.reandroid.xml.XMLNode
    public int getLength() {
        return getTextLength();
    }

    @Override // com.reandroid.xml.XMLNode
    public int getTextLength() {
        String text = getText();
        if (text != null) {
            return text.length();
        }
        return 0;
    }
}
