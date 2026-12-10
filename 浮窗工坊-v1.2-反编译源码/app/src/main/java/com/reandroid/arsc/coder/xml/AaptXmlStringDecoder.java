package com.reandroid.arsc.coder.xml;

import com.reandroid.arsc.item.StringItem;
import com.reandroid.xml.StyleDocument;
import com.reandroid.xml.StyleText;
import com.reandroid.xml.XMLUtil;
import java.io.IOException;
import java.util.Iterator;
import kotlin.text.Typography;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class AaptXmlStringDecoder implements XmlStringDecoder {
    @Override // com.reandroid.arsc.coder.xml.XmlStringDecoder
    public void serializeText(StringItem stringItem, XmlSerializer xmlSerializer) throws IOException {
        StyleDocument styleDocument = stringItem.getStyleDocument();
        if (styleDocument != null) {
            escapeStyleDocument(styleDocument);
            styleDocument.serialize(xmlSerializer);
        } else {
            xmlSerializer.text(decodePlainToAaptString(stringItem.getXml()));
        }
    }

    @Override // com.reandroid.arsc.coder.xml.XmlStringDecoder
    public String decodeAttributeValue(StringItem stringItem) {
        return XMLUtil.escapeXmlChars(stringItem.getXml());
    }

    public static void escapeStyleDocument(StyleDocument styleDocument) {
        Iterator<StyleText> styleTexts = styleDocument.getStyleTexts();
        while (styleTexts.hasNext()) {
            StyleText next = styleTexts.next();
            next.setText(escapeXmlValue(next.getText(false)));
        }
    }

    private String decodePlainToAaptString(String str) {
        return escapeXmlValue(str);
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x005d, code lost:
    
        if (r12 != '\\') goto L37;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String escapeXmlValue(String str) {
        if (str == null || str.isEmpty()) {
            return str;
        }
        char[] charArray = str.toCharArray();
        StringBuilder sb = new StringBuilder(str.length() + 10);
        char c = charArray[0];
        if (c == '#' || c == '?' || c == '@') {
            sb.append('\\');
        }
        int length = charArray.length;
        boolean z = false;
        boolean z2 = false;
        int i = 0;
        boolean z3 = true;
        for (int i2 = 0; i2 < length; i2++) {
            char c2 = charArray[i2];
            if (z2) {
                if (c2 == '>') {
                    i = sb.length() + 1;
                    z = false;
                    z2 = false;
                }
            } else if (c2 == ' ') {
                if (z3) {
                    z = true;
                }
                z3 = true;
            } else {
                if (c2 != '\n') {
                    if (c2 != '\"') {
                        if (c2 != '\'') {
                            if (c2 == '<') {
                                if (z) {
                                    sb.insert(i, Typography.quote).append(Typography.quote);
                                }
                                z3 = false;
                                z2 = true;
                            }
                        }
                    }
                    sb.append('\\');
                    z3 = false;
                }
                z3 = false;
                z = true;
            }
            sb.append(c2);
        }
        if (z || z3) {
            sb.insert(i, Typography.quote).append(Typography.quote);
        }
        return sb.toString();
    }
}
