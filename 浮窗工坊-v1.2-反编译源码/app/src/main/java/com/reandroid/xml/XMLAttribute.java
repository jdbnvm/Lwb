package com.reandroid.xml;

import com.reandroid.common.Namespace;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.xml.base.Attribute;
import java.io.IOException;
import java.util.Objects;
import kotlin.text.Typography;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XMLAttribute extends XMLNode implements Attribute {
    private String mName;
    private XMLNamespace mNamespace;
    private String mValue;

    public XMLAttribute() {
    }

    public XMLAttribute(String str, String str2) {
        this();
        this.mName = str;
        this.mValue = str2;
    }

    @Override // com.reandroid.xml.XMLNode, com.reandroid.xml.base.Node
    public XMLElement getParentNode() {
        return (XMLElement) super.getParentNode();
    }

    public boolean equalsName(String str) {
        if (str == null) {
            return getName() == null;
        }
        String splitPrefix = XMLUtil.splitPrefix(str);
        if (splitPrefix == null || splitPrefix.equals(getPrefix())) {
            return str.equals(getName());
        }
        return false;
    }

    @Override // com.reandroid.xml.base.NamedNode
    public String getName() {
        return getName(false);
    }

    @Override // com.reandroid.xml.base.NamedNode
    public String getName(boolean z) {
        String prefix;
        String str = this.mName;
        return (!z || str == null || (prefix = getPrefix()) == null) ? str : prefix + ":" + str;
    }

    @Override // com.reandroid.xml.base.Attribute, com.reandroid.xml.base.NamedNode
    public XMLNamespace getNamespace() {
        return this.mNamespace;
    }

    @Override // com.reandroid.xml.base.Attribute, com.reandroid.xml.base.NamedNode
    public void setNamespace(Namespace namespace) {
        this.mNamespace = (XMLNamespace) namespace;
    }

    public void setNamespaceFrom(Namespace namespace) {
        String str;
        String str2;
        if (namespace != null) {
            str = namespace.getUri();
            str2 = namespace.getPrefix();
        } else {
            str = null;
            str2 = null;
        }
        setNamespace(str, str2);
    }

    public void setNamespace(String str, String str2) {
        XMLElement parentNode = getParentNode();
        if (parentNode == null) {
            throw new IllegalArgumentException("Parent element is null");
        }
        setNamespace(parentNode.getOrCreateXMLNamespace(str, str2));
    }

    @Override // com.reandroid.xml.base.NamedNode
    public String getPrefix() {
        XMLNamespace namespace = getNamespace();
        if (namespace != null) {
            return namespace.getPrefix();
        }
        String str = this.mName;
        int indexOf = str.indexOf(58);
        if (indexOf > 0) {
            return str.substring(0, indexOf);
        }
        return null;
    }

    @Override // com.reandroid.xml.base.Attribute
    public String getValueAsString() {
        return getValueAsString(false);
    }

    public String getValueAsString(boolean z) {
        String str = this.mValue;
        if (str == null) {
            str = "";
            this.mValue = "";
        }
        return z ? XMLUtil.escapeXmlChars(str, true) : str;
    }

    @Override // com.reandroid.xml.base.Attribute
    public Object getValueAsEncoded() {
        return decodeValue(getValueAsString(true));
    }

    void setFrom(XMLAttribute xMLAttribute) {
        set(xMLAttribute.getName(true), xMLAttribute.getValueAsString(false));
        setNamespaceFrom(xMLAttribute.getNamespace());
    }

    XMLAttribute set(String str, String str2) {
        this.mName = str;
        this.mValue = str2;
        return this;
    }

    @Override // com.reandroid.xml.base.NamedNode
    public void setName(String str) {
        setName(null, null, str);
    }

    public void setName(String str, String str2) {
        setName(str, null, str2);
    }

    public void setName(String str, String str2, String str3) {
        this.mName = XMLUtil.splitName(str3);
        if (XMLUtil.isEmpty(str2)) {
            str2 = XMLUtil.splitPrefix(str3);
        }
        XMLNamespace xMLNamespace = null;
        if (XMLUtil.isEmpty(str)) {
            str = null;
        }
        XMLElement parentNode = getParentNode();
        if (parentNode == null) {
            throw new IllegalArgumentException("Parent element is null");
        }
        if (str != null) {
            if (str2 != null) {
                xMLNamespace = parentNode.getOrCreateXMLNamespace(str, str2);
            } else {
                xMLNamespace = parentNode.getXMLNamespaceByUri(str);
                if (xMLNamespace == null) {
                    throw new IllegalArgumentException("Namespace not found for uri: " + str);
                }
            }
        } else if (str2 != null && (xMLNamespace = parentNode.getXMLNamespaceByPrefix(str2)) == null) {
            throw new IllegalArgumentException("Namespace not found for prefix: " + str2);
        }
        if (xMLNamespace != null) {
            setNamespace(xMLNamespace);
        }
        this.mName = str3;
    }

    public void setValue(String str) {
        this.mValue = str;
    }

    public void setPrefix(String str) {
        if (Objects.equals(str, getPrefix())) {
            return;
        }
        XMLElement parentNode = getParentNode();
        if (parentNode == null) {
            throw new IllegalArgumentException("Parent element is null");
        }
        setNamespace(parentNode.getXMLNamespaceByPrefix(str));
    }

    @Override // com.reandroid.xml.base.XmlSerializable
    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.attribute(getUri(), getName(), getValueAsString(false));
    }

    @Override // com.reandroid.xml.XMLNode
    void write(Appendable appendable, boolean z, boolean z2) throws IOException {
        appendable.append(getName(true));
        appendable.append('=');
        if (z) {
            appendable.append(Typography.quote);
        }
        appendable.append(getValueAsString(z2));
        if (z) {
            appendable.append(Typography.quote);
        }
    }

    public int hashCode() {
        return ObjectsUtil.hash(getName(false));
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof XMLAttribute) {
            return ObjectsUtil.equals(getName(false), ((XMLAttribute) obj).getName(false));
        }
        return false;
    }

    @Override // com.reandroid.xml.XMLNode
    public String toString() {
        return getName(true) + "=\"" + getValueAsString() + "\"";
    }

    static Object decodeValue(String str) {
        if (str == null) {
            return null;
        }
        if (str.equalsIgnoreCase("true")) {
            return Boolean.TRUE;
        }
        if (str.equalsIgnoreCase("false")) {
            return Boolean.FALSE;
        }
        if (str.endsWith("f")) {
            try {
                return Float.valueOf(Float.parseFloat(str));
            } catch (NumberFormatException unused) {
            }
        }
        if (!str.startsWith("0x")) {
            return str;
        }
        try {
            return Integer.valueOf(Long.decode(str).intValue());
        } catch (NumberFormatException unused2) {
            return str;
        }
    }
}
