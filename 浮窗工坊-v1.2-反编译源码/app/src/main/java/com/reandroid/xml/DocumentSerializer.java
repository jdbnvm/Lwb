package com.reandroid.xml;

import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;
import java.util.HashMap;
import java.util.Map;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class DocumentSerializer implements XmlSerializer {
    private XMLElement currentElement;
    private XMLText currentText;
    private XMLDocument document;
    private final Map<String, String> namespaceMap = new HashMap();
    private final Map<String, Object> propertiesMap = new HashMap();
    private final Map<String, Boolean> featureMap = new HashMap();

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void cdsect(String str) throws IOException, IllegalArgumentException, IllegalStateException {
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void docdecl(String str) throws IOException, IllegalArgumentException, IllegalStateException {
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void flush() throws IOException {
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void ignorableWhitespace(String str) throws IOException, IllegalArgumentException, IllegalStateException {
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void processingInstruction(String str) throws IOException, IllegalArgumentException, IllegalStateException {
    }

    public DocumentSerializer(XMLDocument xMLDocument) {
        this.document = xMLDocument;
    }

    public void setDocument(XMLDocument xMLDocument) {
        this.document = xMLDocument;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setFeature(String str, boolean z) throws IllegalArgumentException, IllegalStateException {
        this.featureMap.put(str, Boolean.valueOf(z));
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public boolean getFeature(String str) {
        Boolean bool = this.featureMap.get(str);
        if (bool != null) {
            return bool.booleanValue();
        }
        return false;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setProperty(String str, Object obj) throws IllegalArgumentException, IllegalStateException {
        this.propertiesMap.put(str, obj);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public Object getProperty(String str) {
        return this.propertiesMap.get(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setOutput(OutputStream outputStream, String str) throws IOException, IllegalArgumentException, IllegalStateException {
        throw new IOException("XMLDocument serializer");
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setOutput(Writer writer) throws IOException, IllegalArgumentException, IllegalStateException {
        throw new IOException("XMLDocument serializer");
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void startDocument(String str, Boolean bool) throws IOException, IllegalArgumentException, IllegalStateException {
        this.document.setEncoding(str);
        this.document.setStandalone(bool);
        this.currentElement = null;
        this.currentText = null;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void endDocument() throws IOException, IllegalArgumentException, IllegalStateException {
        this.currentElement = null;
        this.currentText = null;
        this.namespaceMap.clear();
        this.propertiesMap.clear();
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setPrefix(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        this.namespaceMap.put(str2, str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getPrefix(String str, boolean z) throws IllegalArgumentException {
        if (str == null || str.length() == 0) {
            return null;
        }
        Map<String, String> map = this.namespaceMap;
        String str2 = map.get(str);
        if (str2 != null || !z) {
            return str2;
        }
        for (int i = 0; i < 1000; i++) {
            String str3 = "ns" + i;
            if (!map.containsValue(str3)) {
                map.put(str, str3);
                return str3;
            }
        }
        return null;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public int getDepth() {
        XMLElement xMLElement = this.currentElement;
        if (xMLElement != null) {
            return xMLElement.getDepth();
        }
        return 0;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getNamespace() {
        XMLNamespace namespace;
        XMLElement xMLElement = this.currentElement;
        if (xMLElement == null || (namespace = xMLElement.getNamespace()) == null) {
            return null;
        }
        return namespace.getUri();
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getName() {
        XMLElement xMLElement = this.currentElement;
        if (xMLElement != null) {
            return xMLElement.getName(false);
        }
        return null;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer startTag(String str, String str2) throws IOException {
        this.currentText = null;
        XMLNodeTree xMLNodeTree = this.currentElement;
        if (xMLNodeTree == null) {
            xMLNodeTree = this.document;
        }
        XMLElement newElement = xMLNodeTree.newElement();
        newElement.setName(str2);
        this.currentElement = newElement;
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer attribute(String str, String str2, String str3) throws IOException {
        XMLAttribute newAttribute = this.currentElement.newAttribute();
        newAttribute.set(str2, str3);
        newAttribute.setNamespace(str, getPrefix(str, true));
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer endTag(String str, String str2) throws IOException {
        XMLElement xMLElement = this.currentElement;
        if (xMLElement == null) {
            throw new IOException("Invalid state endTag " + str2);
        }
        if (!xMLElement.equalsName(str2)) {
            throw new IOException("Mismatch end: " + str2 + ", expect = " + xMLElement.getName());
        }
        this.currentElement = xMLElement.getParentElement();
        this.currentText = null;
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer text(String str) throws IOException {
        appendText(str);
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer text(char[] cArr, int i, int i2) throws IOException, IllegalArgumentException, IllegalStateException {
        StringBuilder sb = new StringBuilder();
        int i3 = i2 + i;
        while (i < i3) {
            sb.append(cArr[i]);
            i++;
        }
        appendText(sb.toString());
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void entityRef(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        appendText(XMLUtil.decodeEntityRef(str));
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void comment(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getCurrentNode().newComment().setText(str);
    }

    private XMLNodeTree getCurrentNode() {
        XMLElement xMLElement = this.currentElement;
        return xMLElement == null ? this.document : xMLElement;
    }

    private void appendText(String str) {
        XMLText xMLText = this.currentText;
        if (xMLText == null) {
            xMLText = getCurrentNode().newText();
            this.currentText = xMLText;
        }
        xMLText.appendText(str);
    }
}
