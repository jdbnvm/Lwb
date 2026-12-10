package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.refactor.ResourceMergeOption;
import com.reandroid.common.Namespace;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.xml.XMLElement;
import com.reandroid.xml.XMLUtil;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class ResXmlAttributeArray extends CountedBlockList<ResXmlAttribute> implements JSONConvert<JSONArray> {
    public ResXmlAttributeArray(IntegerReference integerReference, IntegerReference integerReference2) {
        super(new AttributesCreator(integerReference), integerReference2);
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean sort(Comparator<? super ResXmlAttribute> comparator) {
        if (!super.sort(comparator)) {
            return false;
        }
        getStartElement().refreshAttributePositions();
        return true;
    }

    private void computePositionalAttributes() {
        ResXmlStartElement startElement = getStartElement();
        startElement.getIdAttributePosition().computePosition();
        startElement.getClassAttributePosition().computePosition();
        startElement.getStyleAttributePosition().computePosition();
    }

    private ResXmlAttributePosition getPosition(int i) {
        if (i != -1) {
            ResXmlStartElement startElement = getStartElement();
            if (i == ResXmlAttributePosition.TYPE_ID) {
                return startElement.getIdAttributePosition();
            }
            if (i == ResXmlAttributePosition.TYPE_CLASS) {
                return startElement.getClassAttributePosition();
            }
            if (i == ResXmlAttributePosition.TYPE_STYLE) {
                return startElement.getStyleAttributePosition();
            }
        }
        return (ResXmlAttributePosition) ObjectsUtil.getNull();
    }

    private ResXmlAttributePosition getPosition(ResXmlAttribute resXmlAttribute) {
        ResXmlStartElement startElement = getStartElement();
        ResXmlAttributePosition idAttributePosition = startElement.getIdAttributePosition();
        if (idAttributePosition.getAttribute() == resXmlAttribute) {
            return idAttributePosition;
        }
        ResXmlAttributePosition classAttributePosition = startElement.getClassAttributePosition();
        if (classAttributePosition.getAttribute() == resXmlAttribute) {
            return classAttributePosition;
        }
        ResXmlAttributePosition styleAttributePosition = startElement.getStyleAttributePosition();
        if (styleAttributePosition.getAttribute() == resXmlAttribute) {
            return styleAttributePosition;
        }
        return null;
    }

    private void linkPositionalAttribute(ResXmlAttribute resXmlAttribute) {
        ResXmlAttributePosition position = getPosition(ResXmlAttributePosition.getPositionType(resXmlAttribute));
        if (position != null) {
            position.setAttribute(resXmlAttribute);
        }
    }

    public void sort() {
        sort(CompareUtil.getComparableComparator());
    }

    private ResXmlStartElement getStartElement() {
        return (ResXmlStartElement) getParentInstance(ResXmlStartElement.class);
    }

    private ResXmlElement element() {
        return (ResXmlElement) getParentInstance(ResXmlElement.class);
    }

    @Override // com.reandroid.arsc.container.BlockList
    public ResXmlAttribute createNext() {
        ResXmlAttribute resXmlAttribute = (ResXmlAttribute) super.createNext();
        updateCountReference();
        return resXmlAttribute;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void setSize(int i) {
        if (i != size()) {
            getCountReference().set(i);
            super.setSize(i);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.container.CountedBlockList, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        int i = getCountReference().get();
        setSize(i);
        if (i != 0) {
            int i2 = getStartElement().getAttributeUnitSize().get();
            for (int i3 = 0; i3 < i; i3++) {
                ResXmlAttribute resXmlAttribute = (ResXmlAttribute) get(i3);
                resXmlAttribute.setAttributesUnitSize(i2);
                int position = blockReader.getPosition();
                resXmlAttribute.readBytes(blockReader);
                blockReader.seek(position + i2);
            }
        }
    }

    public void clear() {
        clearChildes();
        updateCountReference();
    }

    public ResXmlAttribute getOrCreateAndroidAttribute(String str, int i) {
        return getOrCreateAttribute(Namespace.URI_ANDROID, Namespace.PREFIX_ANDROID, str, i);
    }

    public ResXmlAttribute getOrCreateAttribute(String str, String str2, String str3, int i) {
        ResXmlAttribute searchAttribute = searchAttribute(str3, i);
        if (searchAttribute != null) {
            return searchAttribute;
        }
        ResXmlAttribute createNext = createNext();
        createNext.setName(str3, i);
        createNext.setNamespace(str, str2);
        linkPositionalAttribute(createNext);
        return createNext;
    }

    public ResXmlAttribute getOrCreateAttribute(String str, int i) {
        ResXmlAttribute searchAttribute = searchAttribute(str, i);
        if (searchAttribute != null) {
            return searchAttribute;
        }
        ResXmlAttribute createNext = createNext();
        createNext.setName(str, i);
        linkPositionalAttribute(createNext);
        return createNext;
    }

    private ResXmlAttribute searchAttribute(String str, int i) {
        if (i == 0) {
            return searchAttributeByName(str);
        }
        return searchAttributeByResourceId(i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ResXmlAttribute searchAttributeByName(String str) {
        ResXmlAttribute resXmlAttribute = null;
        if (str == null) {
            return null;
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            ResXmlAttribute resXmlAttribute2 = (ResXmlAttribute) get(i);
            if (resXmlAttribute2.equalsName(str)) {
                if (resXmlAttribute2.getNameId() == 0) {
                    return resXmlAttribute2;
                }
                resXmlAttribute = resXmlAttribute2;
            }
        }
        return resXmlAttribute;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ResXmlAttribute searchAttributeByResourceId(int i) {
        if (i == 0) {
            return null;
        }
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            ResXmlAttribute resXmlAttribute = (ResXmlAttribute) get(i2);
            if (i == resXmlAttribute.getNameId()) {
                return resXmlAttribute;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ResXmlAttribute searchAttribute(String str, String str2) {
        int size = size();
        for (int i = 0; i < size; i++) {
            ResXmlAttribute resXmlAttribute = (ResXmlAttribute) get(i);
            if (resXmlAttribute.isEqual(str, str2)) {
                return resXmlAttribute;
            }
        }
        return null;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onPreRemove(ResXmlAttribute resXmlAttribute) {
        super.onPreRemove((ResXmlAttributeArray) resXmlAttribute);
        ResXmlAttributePosition position = getPosition(resXmlAttribute);
        if (position != null) {
            position.setAttribute(null);
        }
        resXmlAttribute.onRemoved();
    }

    public void merge(ResXmlAttributeArray resXmlAttributeArray) {
        Iterator<T> it = resXmlAttributeArray.iterator();
        while (it.hasNext()) {
            ResXmlAttribute resXmlAttribute = (ResXmlAttribute) it.next();
            ResXmlAttribute createNext = createNext();
            createNext.merge(resXmlAttribute);
            mergePositionalAttribute(createNext, resXmlAttributeArray, resXmlAttribute);
        }
    }

    public void mergeWithName(ResourceMergeOption resourceMergeOption, ResXmlAttributeArray resXmlAttributeArray) {
        Iterator<T> it = resXmlAttributeArray.iterator();
        while (it.hasNext()) {
            ResXmlAttribute resXmlAttribute = (ResXmlAttribute) it.next();
            ResXmlAttribute createNext = createNext();
            createNext.mergeWithName(resourceMergeOption, resXmlAttribute);
            mergePositionalAttribute(createNext, resXmlAttributeArray, resXmlAttribute);
        }
    }

    private void mergePositionalAttribute(ResXmlAttribute resXmlAttribute, ResXmlAttributeArray resXmlAttributeArray, ResXmlAttribute resXmlAttribute2) {
        ResXmlAttributePosition position = resXmlAttributeArray.getPosition(resXmlAttribute2);
        if (position != null) {
            getPosition(position.type()).setAttribute(resXmlAttribute);
        }
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        return toJsonArray(this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        if (jSONArray != null) {
            int size = size();
            int length = jSONArray.length();
            setSize(size + length);
            for (int i = 0; i < length; i++) {
                ((ResXmlAttribute) get(size + i)).fromJson(jSONArray.getJSONObject(i));
            }
            computePositionalAttributes();
            sort();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void serialize(XmlSerializer xmlSerializer, boolean z) throws IOException {
        if (z) {
            getStartElement().fixClassStyleAttributeNames();
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            ((ResXmlAttribute) get(i)).serialize(xmlSerializer, z);
        }
    }

    public void parse(XmlPullParser xmlPullParser) throws IOException {
        String str;
        ResXmlNamespace namespaceForPrefix;
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i = 0; i < attributeCount; i++) {
            String attributeName = xmlPullParser.getAttributeName(i);
            String splitPrefix = XMLUtil.splitPrefix(attributeName);
            String splitName = XMLUtil.splitName(attributeName);
            String attributeValue = xmlPullParser.getAttributeValue(i);
            if (!Namespace.isValidNamespace(attributeValue, splitPrefix)) {
                if (splitPrefix == null) {
                    splitPrefix = StringsUtil.emptyToNull(xmlPullParser.getAttributePrefix(i));
                }
                String str2 = splitPrefix;
                if (str2 != null) {
                    str = xmlPullParser.getAttributeNamespace(i);
                    if (StringsUtil.isEmpty(str) && (namespaceForPrefix = element().getNamespaceForPrefix(str2)) != null) {
                        str = namespaceForPrefix.getUri();
                    }
                } else {
                    str = null;
                }
                try {
                    createNext().encode(false, str, str2, splitName, attributeValue);
                } catch (IOException e) {
                    throw new IOException(XMLUtil.getSimplePositionDescription(xmlPullParser) + "\n" + e.getMessage(), e);
                }
            }
        }
        if (attributeCount != 0) {
            computePositionalAttributes();
            sort();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void toXml(XMLElement xMLElement, boolean z) {
        if (z) {
            getStartElement().fixClassStyleAttributeNames();
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            xMLElement.addAttribute(((ResXmlAttribute) get(i)).toXml(z));
        }
    }

    static class AttributesCreator implements Creator<ResXmlAttribute> {
        private final IntegerReference unitSize;

        public AttributesCreator(IntegerReference integerReference) {
            this.unitSize = integerReference;
        }

        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public ResXmlAttribute newInstance() {
            ResXmlAttribute resXmlAttribute = new ResXmlAttribute();
            resXmlAttribute.setAttributesUnitSize(this.unitSize.get());
            return resXmlAttribute;
        }
    }
}
