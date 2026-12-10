package com.reandroid.xml;

import java.io.IOException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XmlIndentingSerializer extends XmlSerializerWrapper {
    public XmlIndentingSerializer(XmlSerializer xmlSerializer) {
        super(xmlSerializer);
    }

    @Override // com.reandroid.xml.XmlSerializerWrapper, org.xmlpull.p020v1.XmlSerializer
    public void startDocument(String str, Boolean bool) throws IOException, IllegalArgumentException, IllegalStateException {
        super.startDocument(str, bool);
        setIndentFeature();
    }

    @Override // com.reandroid.xml.XmlSerializerWrapper, org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer startTag(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        setIndentFeature();
        return super.startTag(str, str2);
    }

    private void setIndentFeature() {
        XMLUtil.setFeatureSafe((XmlSerializer) this, XMLUtil.FEATURE_INDENT_OUTPUT, true);
    }

    public static XmlSerializer create(XmlSerializer xmlSerializer) {
        return containsIndenting(xmlSerializer) ? xmlSerializer : new XmlIndentingSerializer(xmlSerializer);
    }

    private static boolean containsIndenting(XmlSerializer xmlSerializer) {
        boolean z;
        while (true) {
            z = xmlSerializer instanceof XmlIndentingSerializer;
            if (z || !(xmlSerializer instanceof XmlSerializerWrapper)) {
                break;
            }
            xmlSerializer = ((XmlSerializerWrapper) xmlSerializer).getBaseSerializer();
        }
        return z;
    }
}
