package com.reandroid.xml;

import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.xml.base.Node;
import java.io.IOException;
import java.io.StringWriter;
import java.util.Iterator;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public abstract class XMLNode implements Node {
    private int mColumnNumber;
    private int mLineNumber;
    private XMLNode mParent;

    int getLength() {
        return 0;
    }

    int getTextLength() {
        return 0;
    }

    public void parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
    }

    abstract void write(Appendable appendable, boolean z, boolean z2) throws IOException;

    @Override // com.reandroid.xml.base.Node
    public XMLNode getParentNode() {
        return this.mParent;
    }

    public XMLNode getRootParentNode() {
        XMLNode parentNode = getParentNode();
        return parentNode != null ? parentNode.getRootParentNode() : this;
    }

    public Iterator<XMLNode> iterator() {
        return EmptyIterator.m187of();
    }

    public void removeSelf() {
        XMLNode parentNode = getParentNode();
        if (parentNode instanceof XMLNodeTree) {
            ((XMLNodeTree) parentNode).remove(this);
        }
    }

    void setParentNode(XMLNode xMLNode) {
        if (xMLNode != this) {
            this.mParent = xMLNode;
        }
    }

    @Override // com.reandroid.xml.base.Node
    public int getColumnNumber() {
        return this.mColumnNumber;
    }

    @Override // com.reandroid.xml.base.Node
    public void setColumnNumber(int i) {
        this.mColumnNumber = i;
    }

    @Override // com.reandroid.xml.base.Node
    public int getLineNumber() {
        return this.mLineNumber;
    }

    @Override // com.reandroid.xml.base.Node
    public void setLineNumber(int i) {
        this.mLineNumber = i;
    }

    public String toText(boolean z, boolean z2) {
        StringWriter stringWriter = new StringWriter();
        try {
            write(stringWriter, z, z2);
            stringWriter.flush();
            stringWriter.close();
        } catch (IOException unused) {
        }
        return stringWriter.toString();
    }

    public String getDebugText() {
        return XMLDebugStringBuilder.build(this);
    }

    public String toString() {
        return getDebugText();
    }
}
