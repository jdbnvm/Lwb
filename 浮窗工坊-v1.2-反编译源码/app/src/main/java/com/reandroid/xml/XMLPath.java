package com.reandroid.xml;

import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.RecursiveIterator;
import com.reandroid.utils.collection.SingleIterator;
import com.reandroid.xml.base.Attribute;
import com.reandroid.xml.base.Document;
import com.reandroid.xml.base.Element;
import com.reandroid.xml.base.NamedNode;
import com.reandroid.xml.base.Node;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class XMLPath implements Predicate<NamedNode> {
    private final String name;
    private final int nameId;
    private final XMLPath parent;
    private final int type;
    private final Object value;
    private static final int TYPE_UNKNOWN = ObjectsUtil.m171of(-1);
    public static final int TYPE_ELEMENT = ObjectsUtil.m171of(0);
    public static final int TYPE_ATTRIBUTE = ObjectsUtil.m171of(1);
    public static final String ANY_NAME = ObjectsUtil.m174of("*");
    public static final String ANY_ELEMENT_PATH = ObjectsUtil.m174of("**");

    XMLPath(XMLPath xMLPath, String str, int i, int i2, Object obj) throws InvalidPathException {
        this.parent = xMLPath;
        this.name = str;
        this.nameId = i;
        this.type = i2;
        this.value = obj;
        if (xMLPath != null && xMLPath.type() == TYPE_ATTRIBUTE) {
            throw new InvalidPathException("Attribute can not have child");
        }
    }

    XMLPath(XMLPath xMLPath, String str, int i, int i2) throws InvalidPathException {
        this(xMLPath, str, i, i2, null);
    }

    private XMLPath(NamedNode namedNode) {
        Element<?> element;
        int i;
        this.name = namedNode.getName();
        int i2 = TYPE_UNKNOWN;
        if (namedNode instanceof Attribute) {
            i2 = TYPE_ATTRIBUTE;
            Attribute attribute = (Attribute) namedNode;
            element = attribute.getParentNode();
            i = attribute.getNameId();
        } else {
            if (namedNode instanceof Element) {
                i2 = TYPE_ELEMENT;
                Node parentNode = ((Element) namedNode).getParentNode();
                if (parentNode instanceof Element) {
                    element = (Element) parentNode;
                    i = 0;
                }
            }
            element = null;
            i = 0;
        }
        this.parent = element != null ? new XMLPath(element) : null;
        this.type = i2;
        this.nameId = i;
        this.value = null;
    }

    public XMLPath getParent() {
        return this.parent;
    }

    public String getName() {
        return this.name;
    }

    public int getNameId() {
        return this.nameId;
    }

    public XMLPath getPath(int i) {
        for (int i2 = 0; i2 != i; i2++) {
            this = this.getParent();
            if (this == null) {
                return null;
            }
        }
        return this;
    }

    public int depth() {
        XMLPath parent = getParent();
        int i = 0;
        while (parent != null) {
            parent = parent.getParent();
            i++;
        }
        return i;
    }

    public int type() {
        return this.type;
    }

    public Object getValue() {
        return this.value;
    }

    public boolean isAttribute() {
        return type() == TYPE_ATTRIBUTE;
    }

    public boolean isElement() {
        return type() == TYPE_ELEMENT;
    }

    public String getPath() {
        StringBuilder sb = new StringBuilder();
        for (XMLPath xMLPath = this; xMLPath != null; xMLPath = xMLPath.getParent()) {
            int nameId = xMLPath.getNameId();
            if (nameId != 0) {
                sb.insert(0, encodeId(nameId));
            } else {
                sb.insert(0, xMLPath.getName());
            }
            sb.insert(0, getSeparator(xMLPath.type()));
        }
        encodeValue(sb, getValue());
        return sb.toString();
    }

    public XMLPath clearNameId() throws InvalidPathException {
        return changeNameId(0);
    }

    public XMLPath changeNameId(int i) throws InvalidPathException {
        return i == getNameId() ? this : new XMLPath(getParent(), getName(), i, type(), getValue());
    }

    public XMLPath changeName(String str) throws InvalidPathException {
        if (getName().equals(str)) {
            return this;
        }
        validateSimpleName(str);
        return new XMLPath(getParent(), str, getNameId(), type(), getValue());
    }

    public XMLPath parse(String str) throws InvalidPathException {
        return parse(this, str);
    }

    public XMLPath attribute(String str) throws InvalidPathException {
        validateSimpleName(str);
        return new XMLPath(this, str, 0, TYPE_ATTRIBUTE, null);
    }

    public XMLPath attribute(int i) throws InvalidPathException {
        return new XMLPath(this, encodeId(i), i, TYPE_ATTRIBUTE, null);
    }

    public XMLPath attribute(String str, String str2) throws InvalidPathException {
        validateSimpleName(str);
        return new XMLPath(this, str, 0, TYPE_ATTRIBUTE, str2);
    }

    public XMLPath attribute(int i, String str) throws InvalidPathException {
        return new XMLPath(this, encodeId(i), i, TYPE_ATTRIBUTE, str);
    }

    public XMLPath element(String str) throws InvalidPathException {
        if (isAttribute()) {
            throw new InvalidPathException("Attribute can not have child element");
        }
        if (str == null || str.length() == 0) {
            throw new InvalidPathException("Name can not be empty");
        }
        char charAt = str.charAt(0);
        if (charAt == ';') {
            throw new InvalidPathException("Invalid element name: " + str);
        }
        if (charAt != '/') {
            str = "/" + str;
        }
        return parse(this, str);
    }

    public XMLPath value(Object obj) throws InvalidPathException {
        if (obj == null || isAttribute()) {
            return ObjectsUtil.equals(getValue(), obj) ? this : new XMLPath(getParent(), getName(), getNameId(), type(), obj);
        }
        throw new InvalidPathException("Can not add value on non attribute path: " + this);
    }

    public XMLPath alternateValue(Object obj) throws InvalidPathException {
        Object value = getValue();
        if (ObjectsUtil.equals(value, obj)) {
            return this;
        }
        if (value == null) {
            return value(obj);
        }
        return CombinedPath.combined(this, value(obj));
    }

    public XMLPath alternate(String str) throws InvalidPathException {
        return CombinedPath.combined(this, new XMLPath(getParent(), str, 0, type(), getValue()));
    }

    public XMLPath alternate(int i) throws InvalidPathException {
        return CombinedPath.combined(this, new XMLPath(getParent(), encodeId(i), i, type(), getValue()));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* renamed from: matchesName, reason: merged with bridge method [inline-methods] */
    public boolean m7822lambda$search$0$comreandroidxmlXMLPath(int i, NamedNode namedNode) {
        XMLPath path;
        return (namedNode == null || (path = getPath(i)) == null || !path.matchesName(namedNode)) ? false : true;
    }

    protected boolean matchesName(NamedNode namedNode) {
        if (namedNode == null || type() != typeOf(namedNode) || !matchesValue(namedNode)) {
            return false;
        }
        String name = getName();
        if (ANY_NAME.equals(name)) {
            return matchesValue(namedNode);
        }
        int nameId = getNameId();
        if (nameId == 0 || !(namedNode instanceof Attribute)) {
            return name.equals(namedNode.getName());
        }
        return nameId == ((Attribute) namedNode).getNameId();
    }

    protected boolean matchesValue(NamedNode namedNode) {
        Object value = getValue();
        if (value == null) {
            return true;
        }
        if (namedNode instanceof Attribute) {
            return value.equals(((Attribute) namedNode).getValueAsEncoded());
        }
        return false;
    }

    public boolean isAnyName() {
        return ANY_NAME.equals(getName());
    }

    public boolean containsAnyNae() {
        while (this != null) {
            if (this.isAnyName()) {
                return true;
            }
            this = this.getParent();
        }
        return false;
    }

    public boolean isAnyElementPath() {
        return isElement() && ANY_ELEMENT_PATH.equals(getName());
    }

    public boolean containsAnyElementPath() {
        while (this != null) {
            if (this.isAnyElementPath()) {
                return true;
            }
            this = this.getParent();
        }
        return false;
    }

    public boolean containsAnyPathOrName() {
        while (this != null) {
            if (this.isAnyElementPath() || this.isAnyName()) {
                return true;
            }
            this = this.getParent();
        }
        return false;
    }

    @Override // java.util.function.Predicate
    public boolean test(NamedNode namedNode) {
        if (namedNode == null) {
            return false;
        }
        if (isAnyElementPath()) {
            XMLPath parent = getParent();
            if (parent == null) {
                return true;
            }
            while (namedNode != null) {
                if (parent.test(namedNode)) {
                    return true;
                }
                namedNode = getParentNode(namedNode);
            }
            return false;
        }
        if (!matchesName(namedNode)) {
            return false;
        }
        XMLPath parent2 = getParent();
        if (parent2 != null) {
            return parent2.test(getParentNode(namedNode));
        }
        return true;
    }

    public boolean contains(Document<?> document) {
        return findFirst(document) != null;
    }

    public <T extends NamedNode> List<T> list(Document<?> document) {
        return CollectionUtil.toList(find(document));
    }

    public <T extends NamedNode> T findFirst(Document<?> document) {
        return (T) CollectionUtil.getFirst(find(document));
    }

    public <T extends NamedNode> T findFirst(Element<?> element) {
        return (T) CollectionUtil.getFirst(find(element));
    }

    public <T extends NamedNode> Iterator<T> find(Document<?> document) {
        if (document == null) {
            return EmptyIterator.m187of();
        }
        return find(document.getDocumentElement());
    }

    public <T extends NamedNode> Iterator<T> find(Element<?> element) {
        if (element == null) {
            return EmptyIterator.m187of();
        }
        if (isAttribute() && getParent() == null) {
            return findAll(element.getAttributes());
        }
        return findAll(SingleIterator.m208of(element));
    }

    public <E extends NamedNode, T extends NamedNode> Iterator<T> findAll(Iterator<E> it) {
        return (Iterator) ObjectsUtil.cast(search((Iterator) ObjectsUtil.cast(it)));
    }

    /* renamed from: com.reandroid.xml.XMLPath$1 */
    class C11751 extends IterableIterator<NamedNode, NamedNode> {
        C11751(Iterator it) {
            super(it);
        }

        @Override // com.reandroid.utils.collection.IterableIterator
        public Iterator<NamedNode> iterator(NamedNode namedNode) {
            if (namedNode instanceof Element) {
                return RecursiveIterator.m200of(namedNode, new Function() { // from class: com.reandroid.xml.XMLPath$1$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        Iterator it;
                        it = ((Element) ((NamedNode) obj)).iterator(Element.class);
                        return it;
                    }
                });
            }
            return SingleIterator.m208of(namedNode);
        }
    }

    private Iterator<NamedNode> search(Iterator<NamedNode> it) {
        if (containsAnyElementPath()) {
            Iterator c11751 = new C11751(it);
            if (isAttribute()) {
                c11751 = new IterableIterator<NamedNode, NamedNode>(c11751) { // from class: com.reandroid.xml.XMLPath.2
                    @Override // com.reandroid.utils.collection.IterableIterator
                    public Iterator<NamedNode> iterator(NamedNode namedNode) {
                        if (namedNode instanceof Element) {
                            return (Iterator) ObjectsUtil.cast(((Element) namedNode).getAttributes());
                        }
                        return SingleIterator.m208of(namedNode);
                    }
                };
            }
            return FilterIterator.m191of(c11751, this);
        }
        return search(it, depth(), 0);
    }

    private Iterator<NamedNode> search(Iterator<NamedNode> it, final int i, int i2) {
        Iterator<NamedNode> m191of = FilterIterator.m191of(it, new Predicate() { // from class: com.reandroid.xml.XMLPath$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return XMLPath.this.m7822lambda$search$0$comreandroidxmlXMLPath(i, (NamedNode) obj);
            }
        });
        if (i == i2 || !m191of.hasNext()) {
            return m191of;
        }
        int i3 = i - 1;
        final boolean z = i3 == i2 && isAttribute();
        return search(new IterableIterator<NamedNode, NamedNode>(m191of) { // from class: com.reandroid.xml.XMLPath.3
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<NamedNode> iterator(NamedNode namedNode) {
                Element element = (Element) namedNode;
                if (z) {
                    return (Iterator) ObjectsUtil.cast(element.getAttributes());
                }
                return (Iterator) ObjectsUtil.cast(element.iterator(Element.class));
            }
        }, i3, i2);
    }

    protected boolean equalsName(XMLPath xMLPath) {
        if (xMLPath == null) {
            return false;
        }
        if (xMLPath == this) {
            return true;
        }
        if (!(this instanceof CombinedPath) && (xMLPath instanceof CombinedPath)) {
            return xMLPath.equalsName(this);
        }
        if (type() != xMLPath.type() || !equalsValue(xMLPath)) {
            return false;
        }
        int nameId = getNameId();
        if (nameId != 0) {
            return nameId == xMLPath.getNameId();
        }
        return getName().equals(xMLPath.getName());
    }

    protected boolean equalsValue(XMLPath xMLPath) {
        return ObjectsUtil.equals(getValue(), xMLPath.getValue());
    }

    protected int compareName(XMLPath xMLPath) {
        int nameId = getNameId();
        int nameId2 = xMLPath.getNameId();
        if (nameId != 0) {
            if (nameId2 == 0) {
                return -1;
            }
            return CompareUtil.compare(nameId, nameId2);
        }
        if (nameId2 != 0) {
            return 1;
        }
        return getName().compareTo(xMLPath.getName());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof XMLPath)) {
            return false;
        }
        XMLPath xMLPath = (XMLPath) obj;
        return getNameId() == xMLPath.getNameId() && type() == xMLPath.type() && ObjectsUtil.equals(getParent(), xMLPath.getParent()) && ObjectsUtil.equals(getName(), xMLPath.getName()) && ObjectsUtil.equals(getValue(), xMLPath.getValue());
    }

    public int hashCode() {
        return ((((getNameId() + 31) * 31) + type()) * 31) + ObjectsUtil.hash(getParent(), getName(), getValue());
    }

    public String toString() {
        return getPath();
    }

    private static NamedNode getParentNode(NamedNode namedNode) {
        if (namedNode instanceof Element) {
            Node parentNode = ((Element) namedNode).getParentNode();
            if (parentNode instanceof Element) {
                return (NamedNode) parentNode;
            }
            return null;
        }
        if (namedNode instanceof Attribute) {
            return ((Attribute) namedNode).getParentNode();
        }
        return null;
    }

    private static int decodeNameId(String str) {
        if (str.charAt(0) != '@') {
            return 0;
        }
        String substring = str.substring(1);
        try {
            return (int) Long.decode(substring).longValue();
        } catch (NumberFormatException e) {
            throw new InvalidPathException("Invalid name id: " + substring, e);
        }
    }

    static String encodeId(int i) {
        return "@0x" + Long.toHexString(i & 4294967295L);
    }

    static void encodeValue(StringBuilder sb, Object obj) {
        if (obj != null) {
            sb.append('=');
            if (obj instanceof Boolean) {
                sb.append(obj);
                return;
            }
            if (obj instanceof Float) {
                sb.append(obj);
                sb.append('f');
            } else if (obj instanceof String) {
                sb.append(Typography.quote);
                sb.append(obj);
                sb.append(Typography.quote);
            } else if (obj instanceof Number) {
                sb.append(obj);
            }
        }
    }

    static Object decodeValue(String str) {
        int length;
        if (str == null || (length = str.length()) == 0) {
            return null;
        }
        if (length > 1 && str.charAt(0) == '\"') {
            return str.substring(1, length - 1);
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
                return null;
            }
        }
        if (str.startsWith("0x")) {
            try {
                return Integer.valueOf(Long.decode(str).intValue());
            } catch (NumberFormatException unused2) {
            }
        }
        return null;
    }

    private static int typeOf(NamedNode namedNode) {
        if (namedNode instanceof Attribute) {
            return TYPE_ATTRIBUTE;
        }
        if (namedNode instanceof Element) {
            return TYPE_ELEMENT;
        }
        return TYPE_UNKNOWN;
    }

    private static String getSeparator(int i) {
        if (i == TYPE_ATTRIBUTE) {
            return ";";
        }
        return "/";
    }

    /* renamed from: of */
    public static XMLPath m214of(NamedNode namedNode) {
        return new XMLPath(namedNode);
    }

    public static XMLPath compile(String str) throws InvalidPathException {
        return parse(null, str);
    }

    public static XMLPath compile(XMLPath xMLPath, String str) throws InvalidPathException {
        return parse(xMLPath, str);
    }

    public static XMLPath newElement(String str) throws InvalidPathException {
        validateSimpleName(str);
        return new XMLPath(null, str, 0, TYPE_ELEMENT, null);
    }

    private static XMLPath parse(XMLPath xMLPath, String str) throws InvalidPathException {
        String str2;
        int i = TYPE_ATTRIBUTE;
        int lastIndexOf = str.lastIndexOf(59);
        if (lastIndexOf < 0) {
            lastIndexOf = str.lastIndexOf(47);
            i = TYPE_ELEMENT;
        }
        int i2 = i;
        if (lastIndexOf < 0) {
            throw new InvalidPathException("Name should start with / or ;");
        }
        String substring = str.substring(lastIndexOf + 1);
        if (lastIndexOf > 0) {
            xMLPath = parse(xMLPath, str.substring(0, lastIndexOf));
        }
        XMLPath xMLPath2 = xMLPath;
        if (xMLPath2 != null && xMLPath2.isAttribute()) {
            throw new InvalidPathException("Attribute can not have child");
        }
        String str3 = null;
        if (substring.indexOf(124) > 0) {
            String[] split = StringsUtil.split(substring, '|');
            int length = split.length;
            XMLPath[] xMLPathArr = new XMLPath[length];
            for (int i3 = 0; i3 < length; i3++) {
                String str4 = split[i3];
                int indexOf = str4.indexOf(61);
                if (indexOf > 0) {
                    str2 = str4.substring(indexOf + 1);
                    str4 = str4.substring(0, indexOf);
                } else {
                    str2 = null;
                }
                String str5 = str4;
                xMLPathArr[i3] = new XMLPath(xMLPath2, str5, decodeNameId(str5), i2, decodeValue(str2));
            }
            return CombinedPath.combined(xMLPathArr);
        }
        int indexOf2 = substring.indexOf(61);
        if (indexOf2 > 0) {
            str3 = substring.substring(indexOf2 + 1);
            substring = substring.substring(0, indexOf2);
        }
        String str6 = substring;
        return new XMLPath(xMLPath2, str6, decodeNameId(str6), i2, decodeValue(str3));
    }

    private static void validateSimpleName(String str) throws InvalidPathException {
        if (str == null) {
            throw new InvalidPathException("Null name");
        }
        if (str.length() == 0) {
            throw new InvalidPathException("Empty name");
        }
        if (containsIllegalChars(str)) {
            throw new InvalidPathException("Name contains illegal characters: " + str);
        }
    }

    private static boolean containsIllegalChars(String str) {
        return str.indexOf(47) >= 0 || str.indexOf(59) >= 0;
    }

    static class CombinedPath extends XMLPath {
        private final XMLPath[] elements;

        CombinedPath(XMLPath xMLPath, XMLPath[] xMLPathArr) throws InvalidPathException {
            super(xMLPath, combineNames(xMLPathArr), 0, xMLPathArr[0].type());
            this.elements = xMLPathArr;
        }

        public XMLPath[] elements() {
            return this.elements;
        }

        @Override // com.reandroid.xml.XMLPath
        protected boolean matchesName(NamedNode namedNode) {
            if (namedNode == null) {
                return false;
            }
            for (XMLPath xMLPath : elements()) {
                if (xMLPath.matchesName(namedNode)) {
                    return true;
                }
            }
            return false;
        }

        @Override // com.reandroid.xml.XMLPath
        protected boolean equalsName(XMLPath xMLPath) {
            if (super.equalsName(xMLPath)) {
                return true;
            }
            for (XMLPath xMLPath2 : elements()) {
                if (xMLPath2.equalsName(xMLPath)) {
                    return true;
                }
            }
            return false;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.xml.XMLPath, java.util.function.Predicate
        public boolean test(NamedNode namedNode) {
            for (XMLPath xMLPath : elements()) {
                if (xMLPath.test(namedNode)) {
                    return true;
                }
            }
            return false;
        }

        @Override // com.reandroid.xml.XMLPath
        public XMLPath value(Object obj) throws InvalidPathException {
            if (obj != null && !isAttribute()) {
                throw new InvalidPathException("Can not add value on non attribute path: " + this);
            }
            XMLPath[] xMLPathArr = (XMLPath[]) elements().clone();
            int length = xMLPathArr.length;
            for (int i = 0; i < length; i++) {
                xMLPathArr[i] = xMLPathArr[i].value(obj);
            }
            return new CombinedPath(getParent(), xMLPathArr);
        }

        public static XMLPath combined(XMLPath... xMLPathArr) {
            XMLPath combinedPath;
            validatePaths(xMLPathArr);
            if (xMLPathArr.length == 1) {
                return xMLPathArr[0];
            }
            XMLPath xMLPath = null;
            for (int depth = xMLPathArr[0].depth(); depth >= 0; depth--) {
                XMLPath[] atDepth = getAtDepth(xMLPathArr, depth);
                if (atDepth.length == 1) {
                    combinedPath = atDepth[0];
                    if (xMLPath == combinedPath.getParent()) {
                        xMLPath = combinedPath;
                    }
                }
                combinedPath = new CombinedPath(xMLPath, atDepth);
                xMLPath = combinedPath;
            }
            return xMLPath;
        }

        private static XMLPath[] getAtDepth(XMLPath[] xMLPathArr, int i) {
            ArrayCollection arrayCollection = new ArrayCollection(xMLPathArr.length);
            for (XMLPath xMLPath : xMLPathArr) {
                addIfAbsent(arrayCollection, xMLPath.getPath(i));
            }
            arrayCollection.sort(new Comparator() { // from class: com.reandroid.xml.XMLPath$CombinedPath$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return ((XMLPath) obj).compareName((XMLPath) obj2);
                }
            });
            return (XMLPath[]) arrayCollection.toArray(new XMLPath[arrayCollection.size()]);
        }

        private static void addIfAbsent(List<XMLPath> list, XMLPath xMLPath) {
            int i = 0;
            if (xMLPath instanceof CombinedPath) {
                XMLPath[] elements = ((CombinedPath) xMLPath).elements();
                int length = elements.length;
                while (i < length) {
                    addIfAbsent(list, elements[i]);
                    i++;
                }
                return;
            }
            if (xMLPath != null) {
                int size = list.size();
                while (i < size) {
                    if (list.get(i).equalsName(xMLPath)) {
                        return;
                    } else {
                        i++;
                    }
                }
                list.add(xMLPath);
            }
        }

        private static String combineNames(XMLPath[] xMLPathArr) {
            StringBuilder sb = new StringBuilder();
            int length = xMLPathArr.length;
            for (int i = 0; i < length; i++) {
                if (i != 0) {
                    sb.append('|');
                }
                XMLPath xMLPath = xMLPathArr[i];
                int nameId = xMLPath.getNameId();
                if (nameId != 0) {
                    sb.append(XMLPath.encodeId(nameId));
                } else {
                    sb.append(xMLPath.getName());
                }
                encodeValue(sb, xMLPath.getValue());
            }
            return sb.toString();
        }

        private static void validatePaths(XMLPath... xMLPathArr) throws InvalidPathException {
            if (xMLPathArr == null || xMLPathArr.length == 0) {
                throw new InvalidPathException("Paths can not be empty");
            }
            int length = xMLPathArr.length;
            if (length != 1) {
                XMLPath xMLPath = xMLPathArr[0];
                int depth = xMLPath.depth();
                int type = xMLPath.type();
                for (int i = 1; i < length; i++) {
                    XMLPath xMLPath2 = xMLPathArr[i];
                    if (xMLPath2.depth() != depth) {
                        throw new InvalidPathException("Can not combine different depth paths: " + depth + " vs " + xMLPath2.depth());
                    }
                    if (xMLPath2.type() != type) {
                        throw new InvalidPathException("Can not combine different type paths: " + type + " vs " + xMLPath2.type());
                    }
                }
            }
        }
    }

    public static class InvalidPathException extends RuntimeException {
        public InvalidPathException(String str) {
            super(str);
        }

        public InvalidPathException(String str, Throwable th) {
            super(str, th);
        }
    }
}
