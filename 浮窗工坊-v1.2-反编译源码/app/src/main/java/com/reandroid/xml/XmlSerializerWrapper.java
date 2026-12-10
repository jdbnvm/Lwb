package com.reandroid.xml;

import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XmlSerializerWrapper implements XmlSerializer {
    private final XmlSerializer baseSerializer;

    public XmlSerializerWrapper(XmlSerializer xmlSerializer) {
        this.baseSerializer = xmlSerializer;
    }

    public XmlSerializer getBaseSerializer() {
        return this.baseSerializer;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setFeature(String str, boolean z) throws IllegalArgumentException, IllegalStateException {
        getBaseSerializer().setFeature(str, z);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public boolean getFeature(String str) {
        return getBaseSerializer().getFeature(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setProperty(String str, Object obj) throws IllegalArgumentException, IllegalStateException {
        getBaseSerializer().setProperty(str, obj);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public Object getProperty(String str) {
        return getBaseSerializer().getProperty(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setOutput(OutputStream outputStream, String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().setOutput(outputStream, str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setOutput(Writer writer) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().setOutput(writer);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void startDocument(String str, Boolean bool) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().startDocument(str, bool);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void endDocument() throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().endDocument();
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setPrefix(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().setPrefix(str, str2);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getPrefix(String str, boolean z) throws IllegalArgumentException {
        return getBaseSerializer().getPrefix(str, z);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public int getDepth() {
        return getBaseSerializer().getDepth();
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getNamespace() {
        return getBaseSerializer().getNamespace();
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getName() {
        return getBaseSerializer().getName();
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer startTag(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        return getBaseSerializer().startTag(str, str2);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer attribute(String str, String str2, String str3) throws IOException, IllegalArgumentException, IllegalStateException {
        return getBaseSerializer().attribute(str, str2, str3);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer endTag(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        return getBaseSerializer().endTag(str, str2);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer text(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        return getBaseSerializer().text(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public XmlSerializer text(char[] cArr, int i, int i2) throws IOException, IllegalArgumentException, IllegalStateException {
        return getBaseSerializer().text(cArr, i, i2);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void cdsect(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().cdsect(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void entityRef(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().entityRef(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void processingInstruction(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().processingInstruction(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void comment(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().comment(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void docdecl(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().docdecl(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void ignorableWhitespace(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getBaseSerializer().ignorableWhitespace(str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void flush() throws IOException {
        getBaseSerializer().flush();
    }
}
