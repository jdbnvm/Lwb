package com.reandroid.xml;

import com.reandroid.utils.collection.IndexIterator;
import com.reandroid.utils.collection.SizedSupplier;
import com.reandroid.xml.base.Attribute;
import java.io.IOException;
import java.util.Iterator;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class StyleElement extends XMLElement implements Span {
    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.XMLNodeTree
    public XMLComment newComment() {
        return null;
    }

    @Override // com.reandroid.xml.Span
    public StyleElement toElement() {
        return this;
    }

    @Override // com.reandroid.xml.XMLElement
    public StyleElement getParentElement() {
        return (StyleElement) super.getParentElement();
    }

    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.base.Element
    public StyleAttribute getAttributeAt(int i) {
        return (StyleAttribute) super.getAttributeAt(i);
    }

    @Override // com.reandroid.xml.XMLElement
    public void addAttribute(Attribute attribute) {
        if (!(attribute instanceof StyleAttribute)) {
            throw new ClassCastException("Incompatible attribute type: " + attribute.getClass());
        }
        super.addAttribute(attribute);
    }

    @Override // com.reandroid.xml.XMLElement
    public StyleAttribute getAttribute(String str) {
        return (StyleAttribute) super.getAttribute(str);
    }

    @Override // com.reandroid.xml.XMLNodeTree
    public Iterator<StyleElement> getElements() {
        return iterator(StyleElement.class);
    }

    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.base.Element
    public Iterator<StyleAttribute> getAttributes() {
        return new IndexIterator(new SizedSupplier<StyleAttribute>() { // from class: com.reandroid.xml.StyleElement.1
            @Override // com.reandroid.utils.collection.SizedItem
            public int size() {
                return StyleElement.this.getAttributeCount();
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.reandroid.utils.collection.SizedSupplier
            /* renamed from: get */
            public StyleAttribute mo7821get(int i) {
                return StyleElement.this.getAttributeAt(i);
            }
        });
    }

    public String getTagString() {
        String tagName = getTagName();
        String spanAttributes = getSpanAttributes();
        return spanAttributes == null ? tagName : tagName + spanAttributes;
    }

    @Override // com.reandroid.xml.Span
    public String getTagName() {
        return getName();
    }

    @Override // com.reandroid.xml.Span
    public int getFirstChar() {
        XMLNode next;
        Iterator<XMLNode> recursiveNodes = ((XMLNodeTree) getRootParentNode()).recursiveNodes();
        int i = 0;
        while (recursiveNodes.hasNext() && (next = recursiveNodes.next()) != this) {
            i += next.getTextLength();
        }
        return i;
    }

    @Override // com.reandroid.xml.Span
    public int getLastChar() {
        int firstChar = getFirstChar() + getLength();
        return firstChar != 0 ? firstChar - 1 : firstChar;
    }

    @Override // com.reandroid.xml.Span
    public int getSpanOrder() {
        XMLNode next;
        Iterator<XMLNode> recursiveNodes = ((XMLNodeTree) getRootParentNode()).recursiveNodes();
        int i = 0;
        while (recursiveNodes.hasNext() && (next = recursiveNodes.next()) != this) {
            if (next instanceof StyleElement) {
                i++;
            }
        }
        return i;
    }

    @Override // com.reandroid.xml.Span
    public String getSpanAttributes() {
        return SpanAttributesEncoder.encodeAttributes(this);
    }

    @Override // com.reandroid.xml.XMLNode
    int getLength() {
        Iterator<XMLNode> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().getLength();
        }
        return i;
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

    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.XMLNodeTree
    void startSerialize(XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.startTag(null, getName());
        Iterator<StyleAttribute> attributes = getAttributes();
        while (attributes.hasNext()) {
            attributes.next().serialize(xmlSerializer);
        }
    }

    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.XMLNodeTree
    void endSerialize(XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.endTag(null, getName());
    }

    @Override // com.reandroid.xml.XMLNodeTree, com.reandroid.xml.XMLNode, com.reandroid.xml.base.XmlReader
    public void parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        XMLUtil.expectEvent(xmlPullParser, 2);
        setName(xmlPullParser.getName());
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i = 0; i < attributeCount; i++) {
            newAttribute().set(xmlPullParser.getAttributeName(i), xmlPullParser.getAttributeValue(i));
        }
        int next = xmlPullParser.next();
        while (next != 3 && next != 1) {
            if (next == 2) {
                newElement().parse(xmlPullParser);
            } else if (XMLText.isTextEvent(next)) {
                newText().parse(xmlPullParser);
            } else {
                xmlPullParser.next();
            }
            next = xmlPullParser.getEventType();
        }
        if (xmlPullParser.getEventType() == 3) {
            xmlPullParser.next();
        }
    }

    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.base.Element, com.reandroid.xml.base.NodeFactory
    public StyleElement newElement() {
        StyleElement styleElement = new StyleElement();
        add((XMLNode) styleElement);
        return styleElement;
    }

    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.base.NodeFactory
    public StyleText newText() {
        StyleText styleText = new StyleText();
        add((XMLNode) styleText);
        return styleText;
    }

    @Override // com.reandroid.xml.XMLNodeTree
    public StyleText newText(String str) {
        StyleText newText = newText();
        newText.setText(str);
        return newText;
    }

    @Override // com.reandroid.xml.XMLElement, com.reandroid.xml.base.Element
    public StyleAttribute newAttribute() {
        StyleAttribute styleAttribute = new StyleAttribute();
        addAttribute(styleAttribute);
        return styleAttribute;
    }

    void copyFrom(XMLElement xMLElement) {
        setName(xMLElement.getName());
        setVoidHtml(xMLElement.isVoidHtml());
        Iterator<? extends XMLAttribute> attributes = xMLElement.getAttributes();
        while (attributes.hasNext()) {
            newAttribute().setFrom(attributes.next());
        }
        Iterator<XMLNode> it = xMLElement.iterator();
        while (it.hasNext()) {
            XMLNode next = it.next();
            if (next instanceof XMLElement) {
                newElement().copyFrom((XMLElement) next);
            } else if (next instanceof XMLText) {
                getOrCreateLastText().appendText(((XMLText) next).getText());
            } else if (next instanceof XMLCDSect) {
                getOrCreateLastText().appendText(((XMLCDSect) next).getText());
            }
        }
    }

    @Override // com.reandroid.xml.XMLNode
    public String toString() {
        return "[" + getFirstChar() + ", " + getLastChar() + "] " + getTagString();
    }
}
