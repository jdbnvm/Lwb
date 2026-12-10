package com.reandroid.arsc.chunk.xml;

import android.R;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.coder.EncodeResult;
import com.reandroid.arsc.coder.ValueCoder;
import com.reandroid.arsc.coder.XmlSanitizer;
import com.reandroid.arsc.item.ReferenceBlock;
import com.reandroid.arsc.item.ReferenceItem;
import com.reandroid.arsc.item.ResXmlID;
import com.reandroid.arsc.item.ResXmlString;
import com.reandroid.arsc.item.StringItem;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.pool.ResXmlStringPool;
import com.reandroid.arsc.pool.StringPool;
import com.reandroid.arsc.refactor.ResourceMergeOption;
import com.reandroid.arsc.value.AttributeValue;
import com.reandroid.arsc.value.ValueItem;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.arsc.value.attribute.AttributeBag;
import com.reandroid.common.Namespace;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.xml.XMLAttribute;
import com.reandroid.xml.XMLUtil;
import com.reandroid.xml.base.Attribute;
import java.io.IOException;
import kotlin.UByte;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class ResXmlAttribute extends AttributeValue implements Attribute, Comparable<ResXmlAttribute> {
    private static final int OFFSET_NAME = 4;
    private static final int OFFSET_NS = 0;
    private static final int OFFSET_SIZE = 12;
    private static final int OFFSET_STRING = 8;
    private ResXmlStartNamespace mLinkedNamespace;
    private ReferenceItem mNSReference;
    private ReferenceItem mNameIdReference;
    private ReferenceItem mNameReference;
    private ReferenceItem mValueStringReference;
    public static final int ATTRIBUTE_RESOURCE_ID_id = ObjectsUtil.m171of(R.attr.id);
    public static final String ATTRIBUTE_NAME_CLASS = ObjectsUtil.m174of("class");
    public static final String ATTRIBUTE_NAME_STYLE = ObjectsUtil.m174of("style");

    @Override // com.reandroid.xml.base.XmlReader
    public void parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
    }

    @Override // com.reandroid.xml.base.Node
    public void setLineNumber(int i) {
    }

    public ResXmlAttribute(int i) {
        super(i, 12);
        byte[] bytesInternal = getBytesInternal();
        putInteger(bytesInternal, 0, -1);
        putInteger(bytesInternal, 4, -1);
        putInteger(bytesInternal, 8, -1);
    }

    public ResXmlAttribute() {
        this(20);
    }

    public boolean autoSetNamespace() {
        return autoSetNamespace(true);
    }

    public boolean autoSetNamespace(boolean z) {
        if (getNameId() != 0) {
            return autoSetNamespace(resolveName());
        }
        if (!z) {
            return false;
        }
        String uri = getUri();
        if (Namespace.isExternalUri(uri) && Namespace.isValidUri(uri) && Namespace.isValidPrefix(getPrefix())) {
            return false;
        }
        return setNamespace(null, null);
    }

    public boolean autoSetName() {
        return autoSetName(true);
    }

    public boolean autoSetName(boolean z) {
        String name;
        int nameId = getNameId();
        if (nameId == 0) {
            if (z) {
                String uri = getUri();
                if (!Namespace.isExternalUri(uri) || !Namespace.isValidUri(uri) || !Namespace.isValidPrefix(getPrefix())) {
                    return setNamespace(null, null);
                }
            }
            return false;
        }
        ResourceEntry resolveName = resolveName();
        if (resolveName == null || resolveName.isEmpty() || (name = resolveName.getName()) == null) {
            return false;
        }
        boolean autoSetNamespace = autoSetNamespace(resolveName);
        String name2 = getName();
        setName(name, nameId);
        return autoSetNamespace || ObjectsUtil.equals(name2, name);
    }

    private boolean autoSetNamespace(ResourceEntry resourceEntry) {
        if (resourceEntry == null) {
            return false;
        }
        PackageBlock packageBlock = resourceEntry.getPackageBlock();
        String prefix = getPrefix();
        String uri = getUri();
        String name = packageBlock.getName();
        if (!packageBlock.isMultiPackage() && Namespace.isValidPrefix(prefix, name) && Namespace.isValidUri(uri, name)) {
            return false;
        }
        return setNamespace(packageBlock.getUri(), packageBlock.getPrefix());
    }

    @Override // com.reandroid.arsc.value.ValueItem
    public boolean isUndefined() {
        return getNameReference() < 0;
    }

    @Override // com.reandroid.xml.base.NamedNode
    public String getUri() {
        return getString(getNamespaceReference());
    }

    public boolean equalsNameId(int i) {
        return i != 0 && i == getNameId();
    }

    public boolean equalsNameWithNoId(String str) {
        return getNameId() == 0 && equalsName(str);
    }

    public boolean equalsName(String str) {
        if (str == null) {
            return getName() == null;
        }
        String splitPrefix = XMLUtil.splitPrefix(str);
        if (splitPrefix == null || splitPrefix.equals(getPrefix())) {
            return XMLUtil.splitName(str).equals(getName());
        }
        return false;
    }

    public boolean isEqual(String str, String str2) {
        if (str2 == null || !ObjectsUtil.equals(getUri(), str)) {
            return false;
        }
        String splitName = XMLUtil.splitName(str2);
        return splitName.equals(getName(false)) || splitName.equals(decodeName(false));
    }

    @Override // com.reandroid.xml.base.NamedNode
    public String getName(boolean z) {
        String prefix;
        String name = getName();
        return (name == null || !z || (prefix = getPrefix()) == null) ? name : prefix + ":" + name;
    }

    @Override // com.reandroid.xml.base.NamedNode
    public String getName() {
        return getString(getNameReference());
    }

    @Override // com.reandroid.xml.base.NamedNode
    public void setName(String str) {
        setName(str, 0);
    }

    @Override // com.reandroid.arsc.value.AttributeValue
    public String decodePrefix() {
        int nameId = getNameId();
        String prefix = getPrefix();
        if (nameId == 0) {
            if (!Namespace.isValidPrefix(prefix) || !Namespace.isExternalUri(getUri())) {
                return null;
            }
        } else {
            ResourceEntry resolveName = resolveName();
            if (resolveName != null) {
                PackageBlock packageBlock = resolveName.getPackageBlock();
                if (packageBlock.isMultiPackage() || !Namespace.isValidPrefix(prefix, packageBlock.getName())) {
                    return packageBlock.getPrefix();
                }
            } else {
                return Namespace.prefixForResourceId(nameId);
            }
        }
        return prefix;
    }

    public String decodeUri() {
        String uri = getUri();
        int nameId = getNameId();
        if (nameId == 0) {
            if (!Namespace.isExternalUri(uri)) {
                return null;
            }
        } else {
            ResourceEntry resolveName = resolveName();
            if (!Namespace.isValidUri(uri, nameId)) {
                if (resolveName == null) {
                    return Namespace.uriForResourceId(nameId);
                }
                return resolveName.getPackageBlock().getUri();
            }
        }
        return uri;
    }

    @Override // com.reandroid.arsc.value.AttributeValue
    public String decodeName(boolean z) {
        String decodePrefix;
        String decodePrefix2;
        String decodePrefix3;
        int nameId = getNameId();
        if (nameId == 0) {
            String name = getName(false);
            return (!z || (decodePrefix3 = decodePrefix()) == null) ? name : decodePrefix3 + ":" + name;
        }
        ResourceEntry resolveName = resolveName();
        if (resolveName == null || !resolveName.isDeclared()) {
            String decodeUnknownNameId = ValueCoder.decodeUnknownNameId(nameId);
            return (!z || (decodePrefix = decodePrefix()) == null) ? decodeUnknownNameId : decodePrefix + ":" + decodeUnknownNameId;
        }
        String name2 = resolveName.getName();
        return (!z || name2 == null || (decodePrefix2 = decodePrefix()) == null) ? name2 : decodePrefix2 + ":" + name2;
    }

    @Override // com.reandroid.xml.base.NamedNode
    public String getPrefix() {
        ResXmlStartNamespace startNamespace = getStartNamespace();
        if (startNamespace != null) {
            return startNamespace.getPrefix();
        }
        return null;
    }

    @Override // com.reandroid.xml.base.Attribute, com.reandroid.xml.base.NamedNode
    public ResXmlNamespace getNamespace() {
        return getStartNamespace();
    }

    @Override // com.reandroid.xml.base.Attribute, com.reandroid.xml.base.NamedNode
    public void setNamespace(Namespace namespace) {
        if (namespace != null) {
            setNamespace(namespace.getUri(), namespace.getPrefix());
        } else {
            setNamespace(null, null);
        }
    }

    @Override // com.reandroid.xml.base.Attribute, com.reandroid.xml.base.Node
    public ResXmlElement getParentNode() {
        return (ResXmlElement) getParentInstance(ResXmlElement.class);
    }

    @Override // com.reandroid.xml.base.Node
    public int getLineNumber() {
        return getParentNode().getLineNumber();
    }

    public String getValueString() {
        return getString(getValueStringReference());
    }

    @Override // com.reandroid.arsc.value.AttributeValue, com.reandroid.xml.base.Attribute
    public int getNameId() {
        ResXmlID resXmlID = getResXmlID();
        if (resXmlID != null) {
            return resXmlID.get();
        }
        return 0;
    }

    @Override // com.reandroid.arsc.value.AttributeValue
    public void setNameId(int i) {
        ResXmlIDMap resXmlIDMap = getResXmlIDMap();
        if (resXmlIDMap == null) {
            return;
        }
        setNameReference(resXmlIDMap.getOrCreate(i).getIndex());
    }

    @Override // com.reandroid.arsc.value.AttributeValue
    public void setName(String str, int i) {
        if (ObjectsUtil.equals(str, getName()) && i == getNameId()) {
            return;
        }
        unlink(this.mNameReference);
        unLinkNameId(getResXmlID());
        ResXmlString orCreateAttributeName = getOrCreateAttributeName(str, i);
        if (orCreateAttributeName == null) {
            return;
        }
        setNameReference(orCreateAttributeName.getIndex());
        this.mNameReference = link(4);
        linkNameId();
    }

    private void linkStartNameSpace() {
        unLinkStartNameSpace();
        ResXmlStartNamespace startNamespace = getStartNamespace();
        if (startNamespace == null) {
            return;
        }
        this.mLinkedNamespace = startNamespace;
        startNamespace.addAttributeReference(this);
    }

    private void unLinkStartNameSpace() {
        ResXmlStartNamespace resXmlStartNamespace = this.mLinkedNamespace;
        if (resXmlStartNamespace == null) {
            return;
        }
        this.mLinkedNamespace = null;
        resXmlStartNamespace.removeAttributeReference(this);
    }

    private ResXmlStartNamespace getStartNamespace() {
        int namespaceReference = getNamespaceReference();
        if (namespaceReference < 0) {
            return null;
        }
        ResXmlStartNamespace resXmlStartNamespace = this.mLinkedNamespace;
        if (resXmlStartNamespace != null && resXmlStartNamespace.getUriReference() == namespaceReference) {
            return resXmlStartNamespace;
        }
        ResXmlElement parentElement = getParentElement();
        if (parentElement != null) {
            return (ResXmlStartNamespace) parentElement.getNamespaceForUriReference(namespaceReference);
        }
        return null;
    }

    private ResXmlString getOrCreateAttributeName(String str, int i) {
        ResXmlStringPool stringPool = getStringPool();
        if (stringPool == null) {
            return null;
        }
        return stringPool.getOrCreate(i, str);
    }

    public boolean removeSelf() {
        ResXmlElement parentElement = getParentElement();
        if (parentElement != null) {
            return parentElement.removeAttribute(this);
        }
        return false;
    }

    public ResXmlElement getParentElement() {
        return (ResXmlElement) getParent(ResXmlElement.class);
    }

    public int getAttributesUnitSize() {
        return super.getSize() + 12;
    }

    public void setAttributesUnitSize(int i) {
        super.setSize(i - 12);
    }

    private String getString(int i) {
        StringItem stringItem;
        if (getStringPool() == null || (stringItem = getStringItem(i)) == null) {
            return null;
        }
        return stringItem.getHtml();
    }

    private StringItem getStringItem(int i) {
        ResXmlStringPool stringPool;
        if (i >= 0 && (stringPool = getStringPool()) != null) {
            return stringPool.get(i);
        }
        return null;
    }

    private ResXmlID getResXmlID() {
        ResXmlString resXmlString = (ResXmlString) getStringItem(getNameReference());
        if (resXmlString != null) {
            return resXmlString.getResXmlID();
        }
        return null;
    }

    private ResXmlIDMap getResXmlIDMap() {
        ResXmlDocument parentDocument;
        ResXmlElement parentElement = getParentElement();
        if (parentElement == null || (parentDocument = parentElement.getParentDocument()) == null) {
            return null;
        }
        return parentDocument.getResXmlIDMap();
    }

    int getNamespaceReference() {
        return getInteger(getBytesInternal(), 0);
    }

    public boolean setNamespace(String str, String str2) {
        ResXmlNamespace namespaceForPrefix;
        if (str == null && str2 == null) {
            return setNamespaceReference(-1);
        }
        ResXmlElement parentElement = getParentElement();
        if (parentElement == null) {
            return false;
        }
        if (str == null) {
            namespaceForPrefix = parentElement.getNamespaceForPrefix(str2);
            if (namespaceForPrefix == null) {
                namespaceForPrefix = parentElement.getOrCreateNamespace("", str2);
            }
        } else if (str2 != null) {
            namespaceForPrefix = parentElement.getOrCreateNamespace(str, str2);
        } else {
            ResXmlNamespace namespaceForUri = parentElement.getNamespaceForUri(str);
            if (namespaceForUri == null) {
                return setUriWithNullPrefix(str);
            }
            namespaceForPrefix = namespaceForUri;
        }
        if (namespaceForPrefix == null) {
            return false;
        }
        return setNamespaceReference(namespaceForPrefix.getUriReference());
    }

    public boolean setNamespaceReference(int i) {
        if (i == getNamespaceReference()) {
            ResXmlStartNamespace resXmlStartNamespace = this.mLinkedNamespace;
            if (i < 0) {
                if (resXmlStartNamespace == null) {
                    return false;
                }
            } else if (resXmlStartNamespace != null && !resXmlStartNamespace.isRemoved() && resXmlStartNamespace.getUriReference() == i) {
                return false;
            }
        }
        setUriReference(i);
        linkStartNameSpace();
        return true;
    }

    private boolean setUriWithNullPrefix(String str) {
        unLinkStartNameSpace();
        ResXmlStringPool stringPool = getStringPool();
        if (stringPool == null) {
            return false;
        }
        setUriReference(stringPool.getOrCreate(str).getIndex());
        return true;
    }

    void setUriReference(int i) {
        StringItem stringItem = getStringItem(getNamespaceReference());
        putInteger(getBytesInternal(), 0, i);
        if (stringItem != null) {
            stringItem.removeReference(this.mNSReference);
        }
        this.mNSReference = link(0);
    }

    int getNameReference() {
        return getInteger(getBytesInternal(), 4);
    }

    void setNameReference(int i) {
        if (i == getNameReference()) {
            return;
        }
        unLinkNameId(getResXmlID());
        unlink(this.mNameReference);
        putInteger(getBytesInternal(), 4, i);
        this.mNameReference = link(4);
        linkNameId();
    }

    int getValueStringReference() {
        return getInteger(getBytesInternal(), 8);
    }

    void setValueStringReference(int i) {
        ResXmlStringPool stringPool;
        ReferenceBlock referenceBlock;
        if ((i != getValueStringReference() || this.mValueStringReference == null) && (stringPool = getStringPool()) != null) {
            ResXmlString resXmlString = stringPool.get(i);
            unlink(this.mValueStringReference);
            if (resXmlString != null) {
                i = resXmlString.getIndex();
            }
            putInteger(getBytesInternal(), 8, i);
            if (resXmlString != null) {
                referenceBlock = new ReferenceBlock(this, 8);
                resXmlString.addReference(referenceBlock);
            } else {
                referenceBlock = null;
            }
            this.mValueStringReference = referenceBlock;
        }
    }

    @Override // com.reandroid.arsc.value.ValueItem, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        super.onDataLoaded();
        linkAll();
        linkStartNameSpace();
    }

    @Override // com.reandroid.arsc.value.ValueItem
    public void onRemoved() {
        super.onRemoved();
        unLinkStartNameSpace();
        unlinkAll();
    }

    @Override // com.reandroid.arsc.value.ValueItem
    protected void onUnlinkDataString(ReferenceItem referenceItem) {
        unlink(referenceItem);
    }

    @Override // com.reandroid.arsc.value.ValueItem
    protected void onDataChanged() {
        if (getValueType() == ValueType.STRING) {
            setValueStringReference(getData());
        } else {
            setValueStringReference(-1);
        }
    }

    @Override // com.reandroid.arsc.value.Value
    public ResXmlDocument getParentChunk() {
        ResXmlElement parentElement = getParentElement();
        if (parentElement != null) {
            return parentElement.getParentDocument();
        }
        return null;
    }

    private void linkNameId() {
        ResXmlID resXmlID = getResXmlID();
        if (resXmlID != null) {
            if (this.mNameIdReference == null || !resXmlID.hasReference(this)) {
                unLinkNameId(resXmlID);
                ReferenceBlock referenceBlock = new ReferenceBlock(this, 4);
                resXmlID.addReference(referenceBlock);
                this.mNameIdReference = referenceBlock;
            }
        }
    }

    private void unLinkNameId(ResXmlID resXmlID) {
        ResXmlIDMap resXmlIDMap;
        ReferenceItem referenceItem = this.mNameIdReference;
        if (referenceItem == null || resXmlID == null) {
            return;
        }
        resXmlID.removeReference(referenceItem);
        this.mNameIdReference = null;
        if (resXmlID.hasReference() || (resXmlIDMap = getResXmlIDMap()) == null) {
            return;
        }
        resXmlIDMap.removeSafely(resXmlID);
    }

    private void linkAll() {
        unlink(this.mNSReference);
        this.mNSReference = link(0);
        unlink(this.mNameReference);
        this.mNameReference = link(4);
        unlink(this.mValueStringReference);
        this.mValueStringReference = link(8);
        linkNameId();
    }

    private void unlinkAll() {
        unlink(this.mNSReference);
        unlink(this.mNameReference);
        unlink(this.mValueStringReference);
        this.mNSReference = null;
        this.mNameReference = null;
        this.mValueStringReference = null;
        unLinkNameId(getResXmlID());
    }

    private ReferenceItem link(int i) {
        ResXmlStringPool stringPool;
        ResXmlString resXmlString;
        if (i < 0 || (stringPool = getStringPool()) == null || (resXmlString = stringPool.get(getInteger(getBytesInternal(), i))) == null) {
            return null;
        }
        ReferenceBlock referenceBlock = new ReferenceBlock(this, i);
        resXmlString.addReference(referenceBlock);
        return referenceBlock;
    }

    private void unlink(ReferenceItem referenceItem) {
        ResXmlStringPool stringPool;
        if (referenceItem == null || (stringPool = getStringPool()) == null) {
            return;
        }
        stringPool.removeReference(referenceItem);
    }

    @Override // com.reandroid.arsc.value.ValueItem
    public ResXmlStringPool getStringPool() {
        StringPool<?> stringPool = super.getStringPool();
        if (stringPool instanceof ResXmlStringPool) {
            return (ResXmlStringPool) stringPool;
        }
        return null;
    }

    @Override // com.reandroid.arsc.value.ValueItem
    public void merge(ValueItem valueItem) {
        super.merge(valueItem);
        ResXmlAttribute resXmlAttribute = (ResXmlAttribute) valueItem;
        setName(resXmlAttribute.getName(false), resXmlAttribute.getNameId());
        setNamespace(resXmlAttribute.getUri(), resXmlAttribute.getPrefix());
    }

    @Override // com.reandroid.arsc.value.AttributeValue, com.reandroid.arsc.value.ValueItem
    public void mergeWithName(ResourceMergeOption resourceMergeOption, ValueItem valueItem) {
        super.mergeWithName(resourceMergeOption, valueItem);
        ResXmlAttribute resXmlAttribute = (ResXmlAttribute) valueItem;
        setNamespace(resXmlAttribute.getUri(), resXmlAttribute.getPrefix());
    }

    @Override // java.lang.Comparable
    public int compareTo(ResXmlAttribute resXmlAttribute) {
        int nameId = getNameId();
        int nameId2 = resXmlAttribute.getNameId();
        if (nameId == 0 && nameId2 != 0) {
            return 1;
        }
        if (nameId2 == 0 && nameId != 0) {
            return -1;
        }
        if (nameId != 0) {
            return CompareUtil.compare(nameId, nameId2);
        }
        String name = getName();
        if (name == null) {
            name = "";
        }
        String name2 = resXmlAttribute.getName();
        return name.compareTo(name2 != null ? name2 : "");
    }

    @Override // com.reandroid.xml.base.XmlSerializable
    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        serialize(xmlSerializer, true);
    }

    public void serialize(XmlSerializer xmlSerializer, boolean z) throws IOException {
        String decodeValue;
        String name;
        String uri;
        if (getValueType() == ValueType.STRING) {
            String valueAsString = getValueAsString();
            if (valueAsString == null) {
                return;
            }
            decodeValue = XmlSanitizer.escapeSpecialCharacter(valueAsString);
            if (getNameId() == 0 || resolveName() == null) {
                decodeValue = XmlSanitizer.escapeDecodedValue(decodeValue);
            }
        } else {
            decodeValue = decodeValue(z);
        }
        if (z) {
            name = decodeName(false);
            uri = decodeUri();
        } else {
            name = getName(false);
            uri = getUri();
        }
        xmlSerializer.attribute(uri, name, decodeValue);
    }

    public ResourceEntry encodeAttributeName(String str, String str2, String str3) throws IOException {
        setNamespace(str, str2);
        if (!Namespace.isValidUri(str) || Namespace.isExternalUri(str)) {
            setName(str3, 0);
            return null;
        }
        ResourceEntry encodeAttrName = super.encodeAttrName(str2, str3);
        if (encodeAttrName != null) {
            return encodeAttrName;
        }
        String emptyToNull = StringsUtil.emptyToNull(str2);
        if (emptyToNull == null) {
            setName(str3, 0);
            return null;
        }
        throw new IOException("Unknown attribute name '" + emptyToNull + ":" + str3 + "'");
    }

    public void encode(boolean z, String str, String str2, String str3, String str4) throws IOException {
        EncodeResult encodeStyleValue = super.encodeStyleValue(z, encodeAttributeName(str, str2, str3), str4);
        if (encodeStyleValue.isError()) {
            throw new IOException(buildErrorMessage(encodeStyleValue.getError(), str4));
        }
    }

    public void encode(String str, String str2, String str3, String str4, boolean z) throws IOException {
        ResourceEntry encodeAttributeName = encodeAttributeName(str, str2, str3);
        EncodeResult encodeReference = ValueCoder.encodeReference(getPackageBlock(), str4);
        if (encodeReference != null) {
            if (encodeReference.isError()) {
                throw new IOException(buildErrorMessage(encodeReference.getError(), str4));
            }
            setValue(encodeReference);
            return;
        }
        if (encodeAttributeName != null) {
            encodeAttributeName = encodeAttributeName.resolveReference();
        }
        if (encodeAttributeName == null || encodeAttributeName.isEmpty()) {
            EncodeResult encode = ValueCoder.encode(str4);
            if (encode != null) {
                setValue(encode);
                return;
            } else {
                setValueAsString(XmlSanitizer.unEscapeSpecialCharacter(str4));
                return;
            }
        }
        EncodeResult encode2 = AttributeBag.create(encodeAttributeName.get()).encode(str4);
        if (encode2 != null) {
            if (encode2.valueType == ValueType.STRING) {
                setValueAsString(XmlSanitizer.unEscapeSpecialCharacter(str4));
                return;
            } else if (!encode2.isError()) {
                setValue(encode2);
                return;
            } else {
                if (z) {
                    throw new IOException(buildErrorMessage(encode2.getError(), str4));
                }
                logEncodeError(encode2, str4);
            }
        }
        EncodeResult encode3 = ValueCoder.encode(str4);
        if (encode3 != null) {
            setValue(encode3);
        } else {
            setValueAsString(XmlSanitizer.unEscapeSpecialCharacter(str4));
        }
    }

    private void logEncodeError(EncodeResult encodeResult, String str) {
        System.out.println(buildErrorMessage(encodeResult.getError(), str));
    }

    private String buildErrorMessage(String str, String str2) {
        ResXmlElement parentElement = getParentElement();
        return str + ", at line = " + parentElement.getLineNumber() + ", <" + parentElement.getName(true) + " " + getName(true) + "=\"" + str2 + "\"";
    }

    @Override // com.reandroid.arsc.value.ValueItem, com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(ResXmlElement.JSON_name, getName());
        jSONObject.put(ResXmlElement.JSON_id, getNameId());
        jSONObject.put(ResXmlElement.JSON_uri, getUri());
        jSONObject.put(ResXmlElement.JSON_prefix, getPrefix());
        JSONObject json = super.toJson();
        for (String str : json.keySet()) {
            jSONObject.put(str, json.get(str));
        }
        return jSONObject;
    }

    @Override // com.reandroid.arsc.value.ValueItem, com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setName(jSONObject.optString(ResXmlElement.JSON_name, ""), jSONObject.optInt(ResXmlElement.JSON_id, 0));
        setNamespace(jSONObject.optString(ResXmlElement.JSON_uri, null), jSONObject.optString(ResXmlElement.JSON_prefix, null));
        super.fromJson(jSONObject);
    }

    @Deprecated
    public XMLAttribute decodeToXml() {
        return toXml(true);
    }

    public XMLAttribute toXml() {
        return toXml(false);
    }

    public XMLAttribute toXml(boolean z) {
        if (z) {
            return new XMLAttribute(decodeName(false), decodeValue());
        }
        return new XMLAttribute(getName(false), decodeValue(false));
    }

    @Override // com.reandroid.arsc.value.ValueItem
    public String toString() {
        String str;
        String name = getName(true);
        if (name != null) {
            int nameId = getNameId();
            if (nameId != 0) {
                name = name + "(@" + HexUtil.toHex8(nameId) + ")";
            }
            ValueType valueType = getValueType();
            if (valueType == ValueType.STRING) {
                str = getValueAsString();
            } else if (valueType == ValueType.BOOLEAN) {
                str = String.valueOf(getValueAsBoolean());
            } else if (valueType == ValueType.DEC) {
                str = String.valueOf(getData());
            } else {
                str = "[" + valueType + "] " + HexUtil.toHex8(getData());
            }
            return str != null ? name + "=\"" + str + "\"" : name + "[" + valueType + "]=\"" + getData() + "\"";
        }
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(": ");
        sb.append(getIndex());
        sb.append("{NamespaceReference=").append(getNamespaceReference());
        sb.append(", NameReference=").append(getNameReference());
        sb.append(", ValueStringReference=").append(getValueStringReference());
        sb.append(", ValueSize=").append(getSize());
        sb.append(", ValueTypeByte=").append(getType() & UByte.MAX_VALUE);
        sb.append(", Data=").append(getData());
        sb.append("}");
        return sb.toString();
    }
}
