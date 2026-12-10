package com.reandroid.xml;

import java.io.Closeable;
import java.io.IOException;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XmlParserToSerializer {
    private int depth = 0;
    private boolean enableIndent = true;
    private final XmlPullParser parser;
    boolean processNamespace;
    boolean reportNamespaceAttrs;
    private XmlSerializer serializer;

    public XmlParserToSerializer(XmlPullParser xmlPullParser, XmlSerializer xmlSerializer) {
        this.parser = xmlPullParser;
        this.serializer = XmlIndentingSerializer.create(xmlSerializer);
        XMLUtil.setFeatureSafe(xmlPullParser, XmlPullParser.FEATURE_PROCESS_NAMESPACES, true);
        XMLUtil.setFeatureSafe(xmlPullParser, XmlPullParser.FEATURE_REPORT_NAMESPACE_ATTRIBUTES, true);
    }

    public void setEnableIndent(boolean z) {
        if (z != this.enableIndent) {
            this.enableIndent = z;
            XmlSerializer xmlSerializer = this.serializer;
            if (z) {
                this.serializer = XmlIndentingSerializer.create(xmlSerializer);
            } else if (xmlSerializer instanceof XmlIndentingSerializer) {
                this.serializer = ((XmlIndentingSerializer) xmlSerializer).getBaseSerializer();
            }
        }
    }

    public void write() throws IOException, XmlPullParserException {
        XmlPullParser xmlPullParser = this.parser;
        this.processNamespace = XMLUtil.getFeatureSafe(xmlPullParser, XmlPullParser.FEATURE_PROCESS_NAMESPACES, false);
        this.reportNamespaceAttrs = XMLUtil.getFeatureSafe(xmlPullParser, XmlPullParser.FEATURE_REPORT_NAMESPACE_ATTRIBUTES, false);
        for (int nextToken = xmlPullParser.nextToken(); nextEvent(nextToken); nextToken = xmlPullParser.nextToken()) {
        }
        this.serializer.flush();
        close();
    }

    private void close() throws IOException {
        XmlPullParser xmlPullParser = this.parser;
        if (xmlPullParser instanceof Closeable) {
            ((Closeable) xmlPullParser).close();
        }
        XMLUtil.close(this.serializer);
    }

    private boolean nextEvent(int i) throws IOException, XmlPullParserException {
        boolean z = i >= 0;
        switch (i) {
            case 0:
                onStartDocument();
                this.depth++;
                break;
            case 1:
                onEndDocument();
                int i2 = this.depth - 1;
                this.depth = i2;
                if (i2 != 0) {
                }
                break;
            case 2:
                onStartTag();
                this.depth++;
                break;
            case 3:
                onEndTag();
                int i3 = this.depth - 1;
                this.depth = i3;
                if (i3 != 0) {
                }
                break;
            case 4:
                onText();
                break;
            case 5:
                onCdsect();
                break;
            case 6:
                onEntityRef();
                break;
            case 7:
                onIgnorableWhitespace();
                break;
            case 8:
                onProcessingInstruction();
                break;
            case 9:
                onComment();
                break;
            case 10:
                onDocDecl();
                break;
        }
        return z;
    }

    private void onStartDocument() throws IOException {
        this.serializer.startDocument(this.parser.getInputEncoding(), (Boolean) XMLUtil.getPropertySafe(this.parser, XMLUtil.PROPERTY_XMLDECL_STANDALONE));
    }

    private void onStartTag() throws IOException, XmlPullParserException {
        XmlPullParser xmlPullParser = this.parser;
        XmlSerializer xmlSerializer = this.serializer;
        boolean z = this.processNamespace;
        if (!z || !this.reportNamespaceAttrs) {
            int namespaceCount = xmlPullParser.getNamespaceCount(xmlPullParser.getDepth());
            for (int i = 0; i < namespaceCount; i++) {
                xmlSerializer.setPrefix(xmlPullParser.getNamespacePrefix(i), xmlPullParser.getNamespaceUri(i));
            }
        }
        xmlSerializer.startTag(xmlPullParser.getNamespace(), xmlPullParser.getName());
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i2 = 0; i2 < attributeCount; i2++) {
            xmlSerializer.attribute(z ? xmlPullParser.getAttributeNamespace(i2) : null, xmlPullParser.getAttributeName(i2), xmlPullParser.getAttributeValue(i2));
        }
    }

    private void onText() throws IOException {
        this.serializer.text(this.parser.getText());
    }

    private void onEntityRef() throws IOException {
        this.serializer.entityRef(this.parser.getName());
    }

    private void onCdsect() throws IOException {
        this.serializer.cdsect(this.parser.getText());
    }

    private void onComment() throws IOException {
        this.serializer.comment(this.parser.getText());
    }

    private void onEndTag() throws IOException {
        this.serializer.endTag(this.parser.getNamespace(), this.parser.getName());
    }

    private void onEndDocument() throws IOException {
        this.serializer.endDocument();
    }

    private void onDocDecl() throws IOException {
        this.serializer.docdecl(this.parser.getText());
    }

    private void onIgnorableWhitespace() throws IOException {
        this.serializer.ignorableWhitespace(this.parser.getText());
    }

    private void onProcessingInstruction() throws IOException {
        this.serializer.processingInstruction(this.parser.getText());
    }
}
