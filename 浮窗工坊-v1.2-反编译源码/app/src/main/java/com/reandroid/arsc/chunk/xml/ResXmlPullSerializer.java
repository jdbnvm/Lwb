package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.model.ResourceLibrary;
import com.reandroid.xml.XMLUtil;
import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class ResXmlPullSerializer implements XmlSerializer {
    private ResXmlElement mCurrentElement;
    private PackageBlock mCurrentPackage;
    private StringBuilder mCurrentText;
    private ResXmlDocument mDocument;
    private boolean mEndDocument;
    private boolean mValidateValues;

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
    public boolean getFeature(String str) {
        return false;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public Object getProperty(String str) {
        return null;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void ignorableWhitespace(String str) throws IOException, IllegalArgumentException, IllegalStateException {
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void processingInstruction(String str) throws IOException, IllegalArgumentException, IllegalStateException {
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setFeature(String str, boolean z) throws IllegalArgumentException, IllegalStateException {
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setProperty(String str, Object obj) throws IllegalArgumentException, IllegalStateException {
    }

    public ResXmlDocument getResultDocument() {
        ResXmlDocument resXmlDocument = this.mDocument;
        if (resXmlDocument != null) {
            resXmlDocument.refreshFull();
        }
        return resXmlDocument;
    }

    public void setValidateValues(boolean z) {
        this.mValidateValues = z;
    }

    public boolean isValidateValues() {
        return this.mValidateValues;
    }

    public PackageBlock getCurrentPackage() {
        return this.mCurrentPackage;
    }

    public void setCurrentPackage(PackageBlock packageBlock) {
        this.mCurrentPackage = packageBlock;
        ResXmlDocument resXmlDocument = this.mDocument;
        if (resXmlDocument != null) {
            resXmlDocument.setPackageBlock(packageBlock);
        }
    }

    public void setDocument(ResXmlDocument resXmlDocument) {
        this.mDocument = resXmlDocument;
        if (resXmlDocument != null) {
            PackageBlock packageBlock = resXmlDocument.getPackageBlock();
            if (packageBlock == null) {
                resXmlDocument.setPackageBlock(getCurrentPackage());
            } else if (getCurrentPackage() == null) {
                setCurrentPackage(packageBlock);
            }
        }
    }

    private ResXmlDocument getCurrentDocument() {
        ResXmlDocument resXmlDocument = this.mDocument;
        if (this.mEndDocument) {
            this.mCurrentElement = null;
            this.mEndDocument = false;
            resXmlDocument = null;
        }
        if (resXmlDocument == null) {
            resXmlDocument = new ResXmlDocument();
            this.mCurrentElement = null;
            this.mDocument = resXmlDocument;
        }
        if (resXmlDocument.getPackageBlock() == null) {
            resXmlDocument.setPackageBlock(getCurrentPackage());
        }
        return resXmlDocument;
    }

    private ResXmlElement getCurrentElement() {
        ResXmlElement resXmlElement = this.mCurrentElement;
        if (resXmlElement != null) {
            return resXmlElement;
        }
        ResXmlDocument currentDocument = getCurrentDocument();
        ResXmlElement documentElement = currentDocument.getDocumentElement();
        if (documentElement == null) {
            documentElement = currentDocument.newElement();
        }
        this.mCurrentElement = documentElement;
        return documentElement;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setOutput(OutputStream outputStream, String str) throws IOException, IllegalArgumentException, IllegalStateException {
        throw new IllegalArgumentException("Can not set OutputStream");
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setOutput(Writer writer) throws IOException, IllegalArgumentException, IllegalStateException {
        throw new IllegalArgumentException("Can not set OutputStream");
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void startDocument(String str, Boolean bool) throws IOException, IllegalArgumentException, IllegalStateException {
        if (this.mCurrentElement != null) {
            this.mEndDocument = true;
        }
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void endDocument() throws IOException, IllegalArgumentException, IllegalStateException {
        this.mEndDocument = true;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void setPrefix(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        ResXmlElement currentElement = getCurrentElement();
        if (currentElement == null) {
            return;
        }
        currentElement.getOrCreateNamespace(str2, str);
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getPrefix(String str, boolean z) throws IllegalArgumentException {
        ResXmlElement resXmlElement;
        String str2;
        if (str == null || (resXmlElement = this.mCurrentElement) == null) {
            return null;
        }
        ResXmlNamespace namespaceForUri = resXmlElement.getNamespaceForUri(str);
        if (namespaceForUri == null && z) {
            if (str.equals(ResourceLibrary.URI_ANDROID)) {
                str2 = ResourceLibrary.PREFIX_ANDROID;
            } else {
                str2 = ResourceLibrary.PREFIX_APP;
            }
            namespaceForUri = resXmlElement.getOrCreateNamespace(str, str2);
        }
        if (namespaceForUri == null) {
            return null;
        }
        return namespaceForUri.getPrefix();
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public int getDepth() {
        ResXmlElement resXmlElement = this.mCurrentElement;
        if (resXmlElement != null) {
            return resXmlElement.getDepth();
        }
        return 0;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getNamespace() {
        ResXmlElement resXmlElement = this.mCurrentElement;
        if (resXmlElement != null) {
            return resXmlElement.getUri();
        }
        return null;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public String getName() {
        ResXmlElement resXmlElement = this.mCurrentElement;
        if (resXmlElement != null) {
            return resXmlElement.getName();
        }
        return null;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public ResXmlPullSerializer startTag(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        String prefix;
        flushText();
        ResXmlElement currentElement = getCurrentElement();
        int indexOf = str2.indexOf(58);
        if (indexOf > 0) {
            prefix = str2.substring(0, indexOf);
            str2 = str2.substring(indexOf + 1);
        } else {
            ResXmlNamespace namespaceForUri = currentElement.getNamespaceForUri(str);
            prefix = namespaceForUri != null ? namespaceForUri.getPrefix() : null;
        }
        if (currentElement.getName() == null) {
            currentElement.setName(str2);
        } else {
            currentElement = currentElement.newElement();
            this.mCurrentElement = currentElement;
            currentElement.setName(str2);
        }
        currentElement.setNamespace(str, prefix);
        this.mCurrentElement = currentElement;
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public ResXmlPullSerializer attribute(String str, String str2, String str3) throws IOException, IllegalArgumentException, IllegalStateException {
        String str4;
        ResXmlNamespace namespaceForUri;
        ResXmlElement resXmlElement = this.mCurrentElement;
        int indexOf = str2.indexOf(58);
        if (indexOf > 0) {
            str4 = str2.substring(0, indexOf);
            str2 = str2.substring(indexOf + 1);
        } else {
            str4 = null;
        }
        String str5 = str2;
        if (str4 == null && (namespaceForUri = resXmlElement.getNamespaceForUri(str)) != null) {
            str4 = namespaceForUri.getPrefix();
        }
        resXmlElement.newAttribute().encode(isValidateValues(), str, str4, str5, str3);
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public ResXmlPullSerializer endTag(String str, String str2) throws IOException, IllegalArgumentException, IllegalStateException {
        flushText();
        this.mCurrentElement = this.mCurrentElement.getParentElement();
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public ResXmlPullSerializer text(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        appendText(str);
        return this;
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public ResXmlPullSerializer text(char[] cArr, int i, int i2) throws IOException, IllegalArgumentException, IllegalStateException {
        return text(new String(cArr, i, i2));
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void entityRef(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        appendText(XMLUtil.decodeEntityRef(str));
    }

    @Override // org.xmlpull.p020v1.XmlSerializer
    public void comment(String str) throws IOException, IllegalArgumentException, IllegalStateException {
        getCurrentElement().setComment(str);
    }

    private void flushText() {
        StringBuilder sb = this.mCurrentText;
        if (sb != null) {
            String sb2 = sb.toString();
            this.mCurrentText = null;
            if (isIndent(sb2)) {
                return;
            }
            getCurrentElement().newText().setText(sb2);
        }
    }

    private void appendText(String str) {
        if (str == null) {
            return;
        }
        StringBuilder sb = this.mCurrentText;
        if (sb == null) {
            sb = new StringBuilder();
            this.mCurrentText = sb;
        }
        sb.append(str);
    }

    private static boolean isIndent(String str) {
        if (str.length() == 0) {
            return true;
        }
        char[] charArray = str.toCharArray();
        if (charArray[0] != '\n') {
            return false;
        }
        for (int i = 1; i < charArray.length; i++) {
            if (charArray[i] != ' ') {
                return false;
            }
        }
        return true;
    }
}
