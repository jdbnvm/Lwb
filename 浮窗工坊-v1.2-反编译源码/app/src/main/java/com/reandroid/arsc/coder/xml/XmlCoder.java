package com.reandroid.arsc.coder.xml;

import com.reandroid.arsc.array.ResValueMapArray;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.chunk.TypeBlock;
import com.reandroid.arsc.coder.CoderSetting;
import com.reandroid.arsc.coder.EncodeResult;
import com.reandroid.arsc.coder.ValueCoder;
import com.reandroid.arsc.coder.XmlSanitizer;
import com.reandroid.arsc.container.SpecTypePair;
import com.reandroid.arsc.item.TypeString;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.value.AttributeDataFormat;
import com.reandroid.arsc.value.AttributeType;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResConfig;
import com.reandroid.arsc.value.ResTableMapEntry;
import com.reandroid.arsc.value.ResValue;
import com.reandroid.arsc.value.ResValueMap;
import com.reandroid.arsc.value.ValueHeader;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.utils.p014io.IOUtil;
import com.reandroid.xml.StyleDocument;
import com.reandroid.xml.XMLAttribute;
import com.reandroid.xml.XMLElement;
import com.reandroid.xml.XMLFactory;
import com.reandroid.xml.XMLUtil;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.Set;
import java.util.function.Predicate;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XmlCoder {
    static final String ATTR_formats = "formats";
    static final String ATTR_name = "name";
    static final String ATTR_parent = "parent";
    static final String ATTR_quantity = "quantity";
    static final String ATTR_type = "type";
    static final String ATTR_value = "value";
    static final String TAG_item = "item";
    private static XmlCoder sInstance;
    public final ValuesXml VALUES_XML = new ValuesXml(this);
    private CoderSetting setting;

    public CoderSetting getSetting() {
        CoderSetting coderSetting = this.setting;
        if (coderSetting != null) {
            return coderSetting;
        }
        CoderSetting coderSetting2 = new CoderSetting();
        this.setting = coderSetting2;
        return coderSetting2;
    }

    public void setSetting(CoderSetting coderSetting) {
        this.setting = coderSetting;
    }

    public XmlStringDecoder getStringDecoder() {
        return getSetting().getStringDecoder();
    }

    @Deprecated
    public void setLogger(XmlCoderLogger xmlCoderLogger) {
        getSetting().setLogger(xmlCoderLogger);
    }

    @Deprecated
    public XmlCoderLogger getLogger() {
        return getSetting().getLogger();
    }

    public static class ValuesXml {
        private final XmlCoder xmlCoder;
        private final BagRootAttribute BAG_ROOT_ATTRIBUTE = new BagRootAttribute();
        private final BagChild BAG_CHILD = new BagChild(this);

        public ValuesXml(XmlCoder xmlCoder) {
            this.xmlCoder = xmlCoder;
        }

        public XmlStringDecoder getStringDecoder() {
            return this.xmlCoder.getStringDecoder();
        }

        public boolean isAapt() {
            return this.xmlCoder.getSetting().isAapt();
        }

        public void decodeTable(File file, TableBlock tableBlock, Predicate<Entry> predicate) throws IOException {
            logMessage("Resource table ...");
            decodeTable(new ValuesDirectorySerializer(file), tableBlock, predicate);
            logMessage("Finished resource table");
        }

        public void decodeTable(ValuesSerializerFactory valuesSerializerFactory, TableBlock tableBlock, Predicate<Entry> predicate) throws IOException {
            Iterator<PackageBlock> it = tableBlock.listPackages().iterator();
            while (it.hasNext()) {
                decodePackage(valuesSerializerFactory, it.next(), predicate);
            }
        }

        public void decodePackage(ValuesSerializerFactory valuesSerializerFactory, PackageBlock packageBlock, Predicate<Entry> predicate) throws IOException {
            packageBlock.sortTypes();
            for (SpecTypePair specTypePair : packageBlock.listSpecTypePairs()) {
                Set<ResConfig> listResConfig = specTypePair.listResConfig();
                int size = listResConfig.size();
                int i = 0;
                for (ResConfig resConfig : listResConfig) {
                    i++;
                    TypeBlock typeBlock = specTypePair.getTypeBlock(resConfig);
                    logVerbose(i + "/" + size + " " + packageBlock.getName() + ":" + typeBlock.getTypeName() + resConfig.getQualifiers());
                    XmlSerializer createSerializer = valuesSerializerFactory.createSerializer(typeBlock);
                    valuesSerializerFactory.onFinish(createSerializer, decode(createSerializer, specTypePair, resConfig, predicate));
                }
            }
        }

        public int decode(XmlSerializer xmlSerializer, SpecTypePair specTypePair, ResConfig resConfig, Predicate<Entry> predicate) throws IOException {
            return decode(xmlSerializer, specTypePair.getResources(), resConfig, predicate);
        }

        public int decode(XmlSerializer xmlSerializer, Iterator<ResourceEntry> it, ResConfig resConfig, Predicate<Entry> predicate) throws IOException {
            int i = 0;
            while (it.hasNext()) {
                if (decode(xmlSerializer, it.next(), resConfig, predicate)) {
                    i++;
                }
            }
            return i;
        }

        public boolean decode(XmlSerializer xmlSerializer, ResourceEntry resourceEntry, ResConfig resConfig, Predicate<Entry> predicate) throws IOException {
            Entry entry = resourceEntry.get(resConfig);
            if (entry != null && !predicate.test(entry)) {
                if (entry.isComplex()) {
                    decodeBag(xmlSerializer, entry);
                    return true;
                }
                if (!entry.isNull()) {
                    decodeScalar(xmlSerializer, entry);
                    return true;
                }
            }
            return false;
        }

        private void decodeBag(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            String startEntry = startEntry(xmlSerializer, entry);
            this.BAG_ROOT_ATTRIBUTE.decode(xmlSerializer, entry);
            endEntry(xmlSerializer, startEntry, this.BAG_CHILD.decode(xmlSerializer, entry) != 0);
        }

        private void decodeScalar(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            String startEntry = startEntry(xmlSerializer, entry);
            if (ignoreIdValue(entry)) {
                endEntry(xmlSerializer, startEntry);
                return;
            }
            ResValue resValue = entry.getResValue();
            if (resValue.getValueType() == ValueType.STRING) {
                getStringDecoder().serializeText(resValue.getDataAsPoolString(), xmlSerializer);
            } else {
                resValue.serializeText(xmlSerializer, false);
            }
            endEntry(xmlSerializer, startEntry);
        }

        private String startEntry(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            String xmlTag = entry.getXmlTag();
            XmlDecodeUtil.entryIndent(xmlSerializer);
            xmlSerializer.startTag(null, xmlTag);
            xmlSerializer.attribute(null, "name", entry.getName());
            return xmlTag;
        }

        private void endEntry(XmlSerializer xmlSerializer, String str) throws IOException {
            endEntry(xmlSerializer, str, false);
        }

        private void endEntry(XmlSerializer xmlSerializer, String str, boolean z) throws IOException {
            if (z) {
                XmlDecodeUtil.entryIndent(xmlSerializer);
            }
            xmlSerializer.endTag(null, str);
        }

        private boolean ignoreIdValue(Entry entry) {
            ResValue resValue;
            ValueType valueType;
            if (!TypeString.isTypeId(entry.getTypeName())) {
                return false;
            }
            if (isAapt() || (valueType = (resValue = entry.getResValue()).getValueType()) == ValueType.BOOLEAN) {
                return true;
            }
            if (valueType != ValueType.STRING) {
                return false;
            }
            String valueAsString = resValue.getValueAsString();
            return valueAsString == null || valueAsString.length() == 0;
        }

        public void encode(File file, PackageBlock packageBlock) throws IOException, XmlPullParserException {
            encode(XMLFactory.newPullParser(file), packageBlock.getOrCreateTypeBlock(XmlEncodeUtil.getQualifiersFromValuesXml(file), XmlEncodeUtil.getTypeFromValuesXml(file)));
        }

        public void encode(XmlPullParser xmlPullParser, TypeBlock typeBlock) throws IOException, XmlPullParserException {
            boolean z;
            if (xmlPullParser.getEventType() == 0) {
                xmlPullParser.next();
                z = true;
            } else {
                z = false;
            }
            if (XMLUtil.ensureStartTag(xmlPullParser) != 2) {
                throw new XmlEncodeException(xmlPullParser, "Expecting xml state START_TAG but found: " + XMLUtil.toEventName(xmlPullParser.getEventType()));
            }
            if (PackageBlock.TAG_resources.equals(xmlPullParser.getName())) {
                xmlPullParser.next();
            } else if (z) {
                throw new XmlEncodeException(xmlPullParser, "Expecting <resources> tag but found: " + xmlPullParser.getName());
            }
            while (XMLUtil.ensureStartTag(xmlPullParser) == 2) {
                try {
                    encodeEntry(XMLElement.parseElement(xmlPullParser), typeBlock);
                } catch (XmlEncodeException e) {
                    throw new XmlEncodeException(xmlPullParser, e.getMessage());
                }
            }
            IOUtil.close(xmlPullParser);
        }

        public void encodeEntry(XMLElement xMLElement, TypeBlock typeBlock) throws IOException {
            Entry orCreateDefinedEntry = typeBlock.getOrCreateDefinedEntry(xMLElement.getAttributeValue("name"));
            if (orCreateDefinedEntry == null) {
                throw new XmlEncodeException("Undefined entry name: " + xMLElement.getDebugText());
            }
            if (isBag(xMLElement)) {
                encodeBag(xMLElement, orCreateDefinedEntry);
            } else {
                encodeScalar(xMLElement, orCreateDefinedEntry);
            }
        }

        public void encodeScalar(XMLElement xMLElement, Entry entry) throws IOException {
            entry.ensureComplex(false);
            if (isTypeId(xMLElement)) {
                encodeScalarId(xMLElement, entry);
            } else {
                encodeScalarAny(xMLElement, entry);
            }
            checkVisibility(entry);
        }

        public void encodeBag(XMLElement xMLElement, Entry entry) throws IOException {
            entry.ensureComplex(true);
            this.BAG_ROOT_ATTRIBUTE.encode(xMLElement, entry);
            Iterator<? extends XMLElement> elements = xMLElement.getElements();
            while (elements.hasNext()) {
                this.BAG_CHILD.encode(elements.next(), entry);
            }
            ResTableMapEntry resTableMapEntry = entry.getResTableMapEntry();
            if (resTableMapEntry != null) {
                resTableMapEntry.sortIfStyle();
            }
            checkVisibility(entry);
        }

        private boolean isBag(XMLElement xMLElement) {
            String name = xMLElement.getName();
            if ("string".equals(name)) {
                return false;
            }
            if (xMLElement.hasChildElements()) {
                return true;
            }
            if (xMLElement.hasTextNode()) {
                return false;
            }
            return xMLElement.hasAttribute(XmlCoder.ATTR_parent) || xMLElement.hasAttribute(XmlCoder.ATTR_formats) || TypeString.isTypeArray(name);
        }

        private void encodeScalarId(XMLElement xMLElement, Entry entry) throws IOException {
            if (!xMLElement.hasTextNode()) {
                entry.setValueAsBoolean(false);
            } else {
                encodeScalarAny(xMLElement, entry);
            }
            ValueHeader header = entry.getHeader();
            header.setPublic(true);
            header.setWeak(true);
        }

        private void encodeScalarAny(XMLElement xMLElement, Entry entry) throws IOException {
            ResValue resValue = entry.getResValue();
            if (xMLElement.hasChildElements()) {
                resValue.setValueAsString(StyleDocument.copyInner(xMLElement));
                return;
            }
            String textContent = xMLElement.getTextContent();
            EncodeResult encodeReference = ValueCoder.encodeReference(entry.getPackageBlock(), textContent);
            if (encodeReference == null) {
                AttributeDataFormat fromValueTypeName = AttributeDataFormat.fromValueTypeName(xMLElement.getAttributeValue("type"));
                if (fromValueTypeName == null && (fromValueTypeName = AttributeDataFormat.fromValueTypeName(xMLElement.getName())) != AttributeDataFormat.STRING) {
                    fromValueTypeName = null;
                }
                EncodeResult encode = ValueCoder.encode(textContent, fromValueTypeName);
                if (encode == null && fromValueTypeName != null && !fromValueTypeName.contains(ValueType.STRING)) {
                    throw new XmlEncodeException("Invalid value: " + xMLElement);
                }
                encodeReference = encode;
            }
            if (encodeReference != null) {
                if (encodeReference.isError()) {
                    throw new XmlEncodeException(encodeReference.getError() + ": " + xMLElement.getDebugText());
                }
                resValue.setValue(encodeReference);
                return;
            }
            resValue.setValueAsString(StyleDocument.copyInner(xMLElement));
        }

        private boolean isTypeId(XMLElement xMLElement) {
            if (xMLElement.hasChildElements()) {
                return false;
            }
            return TypeString.isTypeId(xMLElement.getName());
        }

        private void checkVisibility(Entry entry) {
            TypeBlock typeBlock;
            ValueHeader header = entry.getHeader();
            if (header == null || (typeBlock = entry.getTypeBlock()) == null) {
                return;
            }
            if (typeBlock.isTypeAttr() || typeBlock.isTypeId()) {
                header.setPublic(true);
            }
        }

        public XmlCoderLogger getLogger() {
            return this.xmlCoder.getSetting().getLogger();
        }

        private void logMessage(String str) {
            XmlCoderLogger logger = getLogger();
            if (logger != null) {
                logger.logMessage("Decoding", str);
            }
        }

        private void logVerbose(String str) {
            XmlCoderLogger logger = getLogger();
            if (logger != null) {
                logger.logMessage("Decoding", str);
            }
        }
    }

    public static class BagChild {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final ValuesXml valuesXml;

        public BagChild(ValuesXml valuesXml) {
            this.valuesXml = valuesXml;
        }

        public XmlStringDecoder getStringDecoder() {
            return this.valuesXml.getStringDecoder();
        }

        public void encode(XMLElement xMLElement, Entry entry) throws IOException {
            ChildType type = ChildType.getType(xMLElement);
            if (type == null) {
                throw new XmlEncodeException("Unknown child bag: " + xMLElement.getDebugText());
            }
            int i = C10221.$SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType[type.ordinal()];
            if (i == 1) {
                encodeAttr(xMLElement, entry);
                return;
            }
            if (i == 2) {
                encodeArray(xMLElement, entry);
            } else if (i == 3) {
                encodePlural(xMLElement, entry);
            } else {
                if (i != 4) {
                    return;
                }
                encodeStyle(xMLElement, entry);
            }
        }

        public int decode(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            int i = C10221.$SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType[ChildType.getType(entry).ordinal()];
            if (i == 1) {
                return decodeAttr(xmlSerializer, entry);
            }
            if (i == 2) {
                return decodeArray(xmlSerializer, entry);
            }
            if (i == 3) {
                return decodePlural(xmlSerializer, entry);
            }
            if (i != 4) {
                return 0;
            }
            return decodeStyle(xmlSerializer, entry);
        }

        public int decodeAttr(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            ResTableMapEntry resTableMapEntry = entry.getResTableMapEntry();
            AttributeDataFormat typeOfBag = AttributeDataFormat.typeOfBag(resTableMapEntry.getByType(AttributeType.FORMATS).getData());
            Iterator<ResValueMap> it = resTableMapEntry.iterator();
            int i = 0;
            while (it.hasNext()) {
                ResValueMap next = it.next();
                if (next.getAttributeType() == null) {
                    startTag(xmlSerializer, typeOfBag.getName());
                    xmlSerializer.attribute(null, "name", next.decodeName());
                    xmlSerializer.attribute(null, "value", next.decodeValue());
                    endTag(xmlSerializer, typeOfBag.getName());
                    i++;
                }
            }
            return i;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public int decodePlural(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            Iterator<T> it = ((ResValueMapArray) entry.getResTableMapEntry().getValue()).iterator();
            int i = 0;
            while (it.hasNext()) {
                ResValueMap resValueMap = (ResValueMap) it.next();
                AttributeType attributeType = resValueMap.getAttributeType();
                if (attributeType != null) {
                    startTag(xmlSerializer, XmlCoder.TAG_item);
                    xmlSerializer.attribute(null, XmlCoder.ATTR_quantity, attributeType.getName());
                    if (resValueMap.getValueType() == ValueType.STRING) {
                        getStringDecoder().serializeText(resValueMap.getDataAsPoolString(), xmlSerializer);
                    } else {
                        resValueMap.serializeText(xmlSerializer);
                    }
                    endTag(xmlSerializer, XmlCoder.TAG_item);
                    i++;
                }
            }
            return i;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public int decodeStyle(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            Iterator<T> it = ((ResValueMapArray) entry.getResTableMapEntry().getValue()).iterator();
            int i = 0;
            while (it.hasNext()) {
                ResValueMap resValueMap = (ResValueMap) it.next();
                startTag(xmlSerializer, XmlCoder.TAG_item);
                boolean z = true;
                String decodeName = resValueMap.decodeName(true);
                if (decodeName == null) {
                    decodeName = ValueCoder.decodeUnknownNameId(resValueMap.getNameId());
                } else {
                    z = false;
                }
                xmlSerializer.attribute(null, "name", decodeName);
                if (resValueMap.getValueType() == ValueType.STRING) {
                    getStringDecoder().serializeText(resValueMap.getDataAsPoolString(), xmlSerializer);
                } else {
                    resValueMap.serializeText(xmlSerializer, z);
                }
                endTag(xmlSerializer, XmlCoder.TAG_item);
                i++;
            }
            return i;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public int decodeArray(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            boolean equals = "array".equals(entry.getXmlTag());
            Iterator<T> it = ((ResValueMapArray) entry.getResTableMapEntry().getValue()).iterator();
            int i = 0;
            while (it.hasNext()) {
                ResValueMap resValueMap = (ResValueMap) it.next();
                startTag(xmlSerializer, XmlCoder.TAG_item);
                if (resValueMap.getValueType() == ValueType.STRING) {
                    getStringDecoder().serializeText(resValueMap.getDataAsPoolString(), xmlSerializer);
                } else {
                    resValueMap.serializeText(xmlSerializer, equals);
                }
                endTag(xmlSerializer, XmlCoder.TAG_item);
                i++;
            }
            return i;
        }

        public void encodeAttr(XMLElement xMLElement, Entry entry) throws IOException {
            AttributeDataFormat fromBagTypeName = AttributeDataFormat.fromBagTypeName(xMLElement.getName());
            entry.ensureComplex(true);
            ResValueMapArray resValueMapArray = entry.getResValueMapArray();
            resValueMapArray.getOrCreateType(AttributeType.FORMATS).addAttributeTypeFormat(fromBagTypeName);
            ResValueMap createNext = resValueMapArray.createNext();
            XMLAttribute attribute = xMLElement.getAttribute("name");
            if (createNext.encodeIdName(attribute.getPrefix(), attribute.getValueAsString()) == null) {
                throw new XmlEncodeException("Unknown " + fromBagTypeName.getName() + " name: " + xMLElement.getDebugText());
            }
            EncodeResult encode = ValueCoder.encode(getValue(xMLElement));
            if (encode == null) {
                throw new XmlEncodeException("Unexpected value: " + xMLElement.getDebugText());
            }
            if (encode.isError()) {
                throw new XmlEncodeException(encode.getError() + ": " + xMLElement.getDebugText());
            }
            createNext.setValue(encode);
            entry.getHeader().setPublic(true);
        }

        public void encodeArray(XMLElement xMLElement, Entry entry) throws IOException {
            entry.ensureComplex(true);
            ResValueMap createNext = entry.getResValueMapArray().createNext();
            createNext.setArrayIndex();
            String textContent = xMLElement.getTextContent();
            EncodeResult encodeReference = ValueCoder.encodeReference(entry.getPackageBlock(), textContent);
            if (encodeReference == null) {
                encodeReference = ValueCoder.encode(textContent, getParentArrayType(xMLElement));
            }
            if (encodeReference != null) {
                if (encodeReference.isError()) {
                    throw new XmlEncodeException("Unexpected array value: " + xMLElement.getDebugText());
                }
                createNext.setValue(encodeReference);
                return;
            }
            createNext.setValueAsString(StyleDocument.copyInner(xMLElement));
        }

        private void startTag(XmlSerializer xmlSerializer, String str) throws IOException {
            XmlDecodeUtil.bagIndent(xmlSerializer);
            xmlSerializer.startTag(null, str);
        }

        private void endTag(XmlSerializer xmlSerializer, String str) throws IOException {
            xmlSerializer.endTag(null, str);
        }

        private AttributeDataFormat getParentArrayType(XMLElement xMLElement) {
            String name;
            int indexOf;
            XMLElement parentElement = xMLElement.getParentElement();
            if (parentElement != null && (indexOf = (name = parentElement.getName()).indexOf(45)) >= 0) {
                return AttributeDataFormat.fromValueTypeName(name.substring(0, indexOf));
            }
            return null;
        }

        public void encodePlural(XMLElement xMLElement, Entry entry) throws IOException {
            AttributeType fromName = AttributeType.fromName(xMLElement.getAttributeValue(XmlCoder.ATTR_quantity));
            if (fromName == null) {
                throw new XmlEncodeException("Failed to get attribute 'quantity'" + xMLElement.getDebugText());
            }
            entry.ensureComplex(true);
            ResValueMap createNext = entry.getResValueMapArray().createNext();
            createNext.setAttributeType(fromName);
            String textContent = xMLElement.getTextContent();
            EncodeResult encodeReference = ValueCoder.encodeReference(entry.getPackageBlock(), textContent);
            if (encodeReference == null) {
                encodeReference = ValueCoder.encode(textContent);
            }
            if (encodeReference != null) {
                if (encodeReference.isError()) {
                    throw new XmlEncodeException(encodeReference.getError() + ": " + xMLElement.getDebugText());
                }
                createNext.setValue(encodeReference);
                return;
            }
            createNext.setValueAsString(StyleDocument.copyInner(xMLElement));
        }

        public void encodeStyle(XMLElement xMLElement, Entry entry) throws IOException {
            entry.ensureComplex(true);
            EncodeResult encodeStyle = entry.getResValueMapArray().createNext().encodeStyle(xMLElement);
            if (encodeStyle.isError()) {
                throw new XmlEncodeException(encodeStyle.getError() + ": " + xMLElement.getDebugText());
            }
        }

        private String getValue(XMLElement xMLElement) {
            String attributeValue = xMLElement.getAttributeValue("value");
            if (attributeValue != null) {
                return attributeValue;
            }
            String textContent = xMLElement.getTextContent();
            return textContent != null ? textContent.trim() : textContent;
        }
    }

    /* renamed from: com.reandroid.arsc.coder.xml.XmlCoder$1 */
    static /* synthetic */ class C10221 {
        static final /* synthetic */ int[] $SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType;

        static {
            int[] iArr = new int[ChildType.values().length];
            $SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType = iArr;
            try {
                iArr[ChildType.ATTR.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType[ChildType.ARRAY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType[ChildType.PLURAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType[ChildType.STYLE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public static class BagRootAttribute {
        public void decode(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            decodeParent(xmlSerializer, entry);
            decodeAttrTypes(xmlSerializer, entry);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public void decodeAttrTypes(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            if (entry.getTypeBlock().isTypeAttr()) {
                ResValueMapArray resValueMapArray = (ResValueMapArray) entry.getResTableMapEntry().getValue();
                Iterator<T> it = resValueMapArray.iterator();
                while (it.hasNext()) {
                    ResValueMap resValueMap = (ResValueMap) it.next();
                    AttributeType attributeType = resValueMap.getAttributeType();
                    if (attributeType != null) {
                        resValueMap.serializeAttribute(xmlSerializer, attributeType.getName(), resValueMapArray.size() > 1);
                    }
                }
            }
        }

        public void decodeParent(XmlSerializer xmlSerializer, Entry entry) throws IOException {
            ResTableMapEntry resTableMapEntry = entry.getResTableMapEntry();
            String decodeParentId = resTableMapEntry.decodeParentId();
            if (decodeParentId != null) {
                xmlSerializer.attribute(null, XmlCoder.ATTR_parent, decodeParentId);
                return;
            }
            if (resTableMapEntry.isStyle()) {
                if (resTableMapEntry.childesCount() == 0 || entry.getName().indexOf(46) > 0 || entry.getResourceEntry().getConfigsCount() > 1) {
                    xmlSerializer.attribute(null, XmlCoder.ATTR_parent, "");
                }
            }
        }

        public void encode(XMLElement xMLElement, Entry entry) throws IOException {
            Iterator<? extends XMLAttribute> attributes = xMLElement.getAttributes();
            while (attributes.hasNext()) {
                encode(attributes.next(), entry);
            }
        }

        public void encode(XMLAttribute xMLAttribute, Entry entry) throws IOException {
            if (xMLAttribute.getPrefix() != null) {
                throw new XmlEncodeException("Unknown root attribute: " + xMLAttribute.getDebugText());
            }
            encode(xMLAttribute.getName(false), xMLAttribute.getValueAsString(false), entry);
        }

        public void encode(String str, String str2, Entry entry) throws IOException {
            if (str.equals("name")) {
                encodeName(str2, entry);
                return;
            }
            if (str.equals(XmlCoder.ATTR_parent)) {
                encodeParent(str2, entry);
                return;
            }
            if (str.equals(XmlCoder.ATTR_formats)) {
                encodeFormats(str2, entry);
                return;
            }
            AttributeType fromName = AttributeType.fromName(str);
            if (fromName != null) {
                encodeType(fromName, str2, entry);
            }
        }

        public void encodeType(AttributeType attributeType, String str, Entry entry) throws IOException {
            entry.ensureComplex(true);
            ResValueMap orCreateType = entry.getResValueMapArray().getOrCreateType(attributeType);
            EncodeResult encodeReference = ValueCoder.encodeReference(entry.getPackageBlock(), str);
            if (encodeReference != null) {
                if (encodeReference.isError()) {
                    throw new XmlEncodeException(encodeReference.getError());
                }
                orCreateType.setValue(encodeReference);
                return;
            }
            EncodeResult encode = ValueCoder.encode(str);
            if (encode != null) {
                if (encode.isError()) {
                    throw new XmlEncodeException(encode.getError());
                }
                orCreateType.setValue(encode);
                return;
            }
            orCreateType.setValueAsString(XmlSanitizer.unEscapeUnQuote(str));
        }

        public void encodeFormats(String str, Entry entry) {
            entry.ensureComplex(true);
            entry.getResValueMapArray().getOrCreateType(AttributeType.FORMATS).setData(AttributeDataFormat.sum(AttributeDataFormat.parseValueTypes(str)));
        }

        public void encodeParent(String str, Entry entry) throws IOException {
            EncodeResult encodeReference = ValueCoder.encodeReference(entry.getPackageBlock(), str);
            if (encodeReference != null) {
                if (encodeReference.isError()) {
                    throw new XmlEncodeException(encodeReference.getError());
                }
                entry.ensureComplex(true);
                entry.getResTableMapEntry().setParentId(encodeReference.value);
            }
        }

        public void encodeName(String str, Entry entry) {
            if (entry.isDefined() || str == null || str.length() == 0) {
                return;
            }
            entry.setName(str);
        }
    }

    enum ChildType {
        ATTR,
        ARRAY,
        PLURAL,
        STYLE;

        public static ChildType getType(XMLElement xMLElement) {
            String name = xMLElement.getName(false);
            if (AttributeDataFormat.fromBagTypeName(name) != null) {
                return ATTR;
            }
            if (!XmlCoder.TAG_item.equals(name)) {
                return null;
            }
            if (xMLElement.getAttribute("name") != null) {
                return STYLE;
            }
            int attributeCount = xMLElement.getAttributeCount();
            if (attributeCount == 0 || (attributeCount == 1 && xMLElement.getAttribute("type") != null)) {
                return ARRAY;
            }
            AttributeType fromName = AttributeType.fromName(xMLElement.getAttributeValue(XmlCoder.ATTR_quantity));
            if (fromName != null && fromName.isPlural()) {
                return PLURAL;
            }
            return STYLE;
        }

        public static ChildType getType(Entry entry) {
            ResTableMapEntry resTableMapEntry = entry.getResTableMapEntry();
            if (resTableMapEntry.isAttr()) {
                return ATTR;
            }
            if (resTableMapEntry.isArray()) {
                return ARRAY;
            }
            if (resTableMapEntry.isPlural()) {
                return PLURAL;
            }
            return STYLE;
        }
    }

    public static XmlCoder getInstance() {
        XmlCoder xmlCoder;
        XmlCoder xmlCoder2 = sInstance;
        if (xmlCoder2 != null) {
            return xmlCoder2;
        }
        synchronized (XmlCoder.class) {
            xmlCoder = sInstance;
            if (xmlCoder == null) {
                xmlCoder = new XmlCoder();
                sInstance = xmlCoder;
            }
        }
        return xmlCoder;
    }
}
