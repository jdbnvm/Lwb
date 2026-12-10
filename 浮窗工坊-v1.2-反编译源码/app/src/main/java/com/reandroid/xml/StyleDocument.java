package com.reandroid.xml;

import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.p014io.IOUtil;
import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;
import java.util.Iterator;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public class StyleDocument extends XMLDocument implements SpanSet<StyleElement>, Comparable<StyleDocument> {
    private static final XmlPullParser PARSER = XMLFactory.newPullParser();

    public boolean hasElements() {
        return getElements().hasNext();
    }

    @Override // com.reandroid.xml.XMLNodeTree
    public Iterator<StyleElement> getElements() {
        return iterator(StyleElement.class);
    }

    @Override // com.reandroid.xml.SpanSet
    public Iterator<StyleElement> getSpans() {
        return InstanceIterator.m194of(recursiveNodes(), StyleElement.class);
    }

    public Iterator<StyleText> getStyleTexts() {
        return InstanceIterator.m194of(recursiveNodes(), StyleText.class);
    }

    public String getXml() {
        return toText(true, false);
    }

    public String getXml(boolean z) {
        return toText(true, z);
    }

    public String getHtml() {
        return getText(false, false);
    }

    public String getText(boolean z, boolean z2) {
        return toText(z, z2);
    }

    public String getStyledString() {
        StringWriter stringWriter = new StringWriter();
        try {
            writeStyledText(stringWriter);
            stringWriter.flush();
            stringWriter.close();
        } catch (IOException unused) {
        }
        return stringWriter.toString();
    }

    void writeStyledText(Appendable appendable) throws IOException {
        Iterator<XMLNode> it = iterator();
        while (it.hasNext()) {
            XMLNode next = it.next();
            if (next instanceof StyleText) {
                ((StyleText) next).writeStyledText(appendable);
            } else if (next instanceof StyleElement) {
                ((StyleElement) next).writeStyledText(appendable);
            }
        }
    }

    public void parseString(String str) throws XmlPullParserException, IOException {
        XmlPullParser xmlPullParser = PARSER;
        synchronized (xmlPullParser) {
            xmlPullParser.setInput(new StringReader("<parser>" + str + "</parser>"));
            XMLUtil.setFeatureRelaxed(xmlPullParser, true);
            XMLUtil.ensureStartTag(xmlPullParser);
            xmlPullParser.nextToken();
            parseInner(xmlPullParser);
            IOUtil.close(xmlPullParser);
        }
    }

    @Override // java.lang.Comparable
    public int compareTo(StyleDocument styleDocument) {
        if (styleDocument == null) {
            return 0;
        }
        return getStyledString().compareTo(styleDocument.getStyledString());
    }

    public int hashCode() {
        return getXml().hashCode();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof StyleDocument) {
            return getXml().equals(((StyleDocument) obj).getXml());
        }
        return false;
    }

    @Override // com.reandroid.xml.XMLDocument, com.reandroid.xml.base.NodeFactory
    public StyleElement newElement() {
        StyleElement styleElement = new StyleElement();
        add((XMLNode) styleElement);
        return styleElement;
    }

    @Override // com.reandroid.xml.XMLDocument, com.reandroid.xml.base.NodeFactory
    public StyleText newText() {
        StyleText styleText = new StyleText();
        add((XMLNode) styleText);
        return styleText;
    }

    @Override // com.reandroid.xml.XMLDocument, com.reandroid.xml.XMLNodeTree
    public StyleText newText(String str) {
        return (StyleText) super.newText(str);
    }

    @Override // com.reandroid.xml.XMLDocument, com.reandroid.xml.XMLNodeTree
    public XMLComment newComment() {
        throw new IllegalArgumentException("Can not create comment at style document: " + getClass());
    }

    public static StyleDocument parseNext(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        StyleDocument styleDocument = new StyleDocument();
        styleDocument.parseInner(xmlPullParser);
        return styleDocument;
    }

    public static StyleDocument copyInner(XMLElement xMLElement) {
        StyleDocument styleDocument = new StyleDocument();
        Iterator<XMLNode> it = xMLElement.iterator();
        while (it.hasNext()) {
            XMLNode next = it.next();
            if (next instanceof XMLElement) {
                styleDocument.newElement().copyFrom((XMLElement) next);
            } else if (next instanceof XMLText) {
                styleDocument.newText(((XMLText) next).getText());
            }
        }
        return styleDocument;
    }

    public static StyleDocument parseStyledString(String str) throws XmlPullParserException, IOException {
        StyleDocument styleDocument = new StyleDocument();
        styleDocument.parseString(str);
        return styleDocument;
    }

    public static StyleDocument create(String str) {
        try {
            return parseStyledString(str);
        } catch (Exception unused) {
            return null;
        }
    }
}
