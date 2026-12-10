package com.reandroid.xml.source;

import com.reandroid.xml.XMLFactory;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public class XMLStringParserSource implements XMLParserSource {
    private final String path;
    private final String xmlContent;

    public XMLStringParserSource(String str, String str2) {
        this.path = str;
        this.xmlContent = str2;
    }

    @Override // com.reandroid.xml.source.XMLParserSource
    public XmlPullParser getParser() throws XmlPullParserException {
        return XMLFactory.newPullParser(this.xmlContent);
    }

    @Override // com.reandroid.xml.source.XMLParserSource
    public String getPath() {
        return this.path;
    }

    public String getXmlContent() {
        return this.xmlContent;
    }

    public String toString() {
        return getPath();
    }
}
