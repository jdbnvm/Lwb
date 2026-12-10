package com.reandroid.xml;

import com.reandroid.utils.StringsUtil;
import java.io.IOException;
import kotlin.text.Typography;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XMLDocType extends XMLNode {
    private String mName;

    public XMLDocType(String str) {
        this.mName = str;
    }

    public XMLDocType() {
        this(null);
    }

    public String getName() {
        return this.mName;
    }

    public void setName(String str) {
        this.mName = str;
    }

    @Override // com.reandroid.xml.XMLNode
    void write(Appendable appendable, boolean z, boolean z2) throws IOException {
        String name = getName();
        if (name != null) {
            appendable.append("<!DOCTYPE");
            appendable.append(' ');
            appendable.append(name);
            appendable.append(Typography.greater);
        }
    }

    @Override // com.reandroid.xml.XMLNode, com.reandroid.xml.base.XmlReader
    public void parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        XMLUtil.expectEvent(xmlPullParser, 10);
        String trimStart = StringsUtil.trimStart(xmlPullParser.getText(), ' ');
        setName(trimStart);
        if (trimStart != null && trimStart.contains("html")) {
            XMLUtil.setFeatureRelaxed(xmlPullParser, true);
        }
        xmlPullParser.nextToken();
    }

    @Override // com.reandroid.xml.base.XmlSerializable
    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        String name = getName();
        if (name != null) {
            xmlSerializer.docdecl(" " + name);
        }
    }

    @Override // com.reandroid.xml.XMLNode
    public String toString() {
        return "<!DOCTYPE " + getName() + ">";
    }
}
