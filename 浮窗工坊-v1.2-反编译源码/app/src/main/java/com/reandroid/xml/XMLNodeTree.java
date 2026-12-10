package com.reandroid.xml;

import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.IndexIterator;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.collection.RecursiveIterator;
import com.reandroid.utils.collection.ReversedIterator;
import com.reandroid.utils.collection.SizedSupplier;
import com.reandroid.xml.base.NodeTree;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public abstract class XMLNodeTree extends XMLNode implements NodeTree<XMLNode>, Iterable<XMLNode>, SizedSupplier<XMLNode> {
    private static final ArrayCollection<XMLNode> EMPTY = ArrayCollection.empty();
    private static final int TRIM_INTERVAL = 1000;
    private int lastTrimSize;
    private ArrayCollection<XMLNode> mNodeList = EMPTY;

    abstract void endSerialize(XmlSerializer xmlSerializer) throws IOException;

    public abstract XMLElement newElement();

    public abstract XMLText newText();

    protected void onEndParse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
    }

    protected void onStartParse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
    }

    abstract void startSerialize(XmlSerializer xmlSerializer) throws IOException;

    public XMLNode getLast() {
        int size = size();
        if (size == 0) {
            return null;
        }
        return this.mNodeList.get(size - 1);
    }

    public XMLElement getLastElement() {
        return (XMLElement) CollectionUtil.getFirst(getElementsReversed());
    }

    @Override // com.reandroid.xml.base.NodeTree
    public void clear() {
        if (size() == 0) {
            return;
        }
        synchronized (this) {
            this.mNodeList.clear();
            this.mNodeList.trimToSize();
            this.lastTrimSize = 0;
        }
    }

    public Iterator<XMLNode> iterator(Predicate<? super XMLNode> predicate) {
        return new IndexIterator(this, predicate);
    }

    @Override // com.reandroid.xml.XMLNode, com.reandroid.xml.base.NodeTree
    public Iterator<XMLNode> iterator() {
        return new IndexIterator(this);
    }

    public Iterator<XMLNode> reversedIterator() {
        int size = size();
        return new ReversedIterator<XMLNode>(size - 1, size) { // from class: com.reandroid.xml.XMLNodeTree.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.reandroid.utils.collection.ReversedIterator
            public XMLNode get(int i) {
                return XMLNodeTree.this.mo7821get(i);
            }
        };
    }

    public Iterator<XMLNode> recursiveNodes() {
        return RecursiveIterator.m200of(this, new Function() { // from class: com.reandroid.xml.XMLNodeTree$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((XMLNode) obj).iterator();
            }
        });
    }

    @Override // com.reandroid.xml.base.NodeTree
    public int size() {
        return this.mNodeList.size();
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.utils.collection.SizedSupplier
    /* renamed from: get, reason: merged with bridge method [inline-methods] */
    public XMLNode mo7821get(int i) {
        XMLNode xMLNode;
        synchronized (this) {
            xMLNode = this.mNodeList.get(i);
        }
        return xMLNode;
    }

    public void addAll(Iterable<? extends XMLNode> iterable) {
        Iterator<? extends XMLNode> it = iterable.iterator();
        while (it.hasNext()) {
            add(it.next());
        }
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean add(XMLNode xMLNode) {
        boolean add;
        if (xMLNode == null || xMLNode == this) {
            return false;
        }
        synchronized (this) {
            ArrayCollection<XMLNode> arrayCollection = this.mNodeList;
            if (arrayCollection == EMPTY) {
                arrayCollection = new ArrayCollection<>();
                this.mNodeList = arrayCollection;
            }
            if (arrayCollection.containsExact(xMLNode)) {
                throw new IllegalArgumentException("Duplicate node: " + xMLNode);
            }
            add = this.mNodeList.add(xMLNode);
            xMLNode.setParentNode(this);
            if (this.mNodeList.size() - this.lastTrimSize > 1000) {
                this.mNodeList.trimToSize();
                this.lastTrimSize = this.mNodeList.size();
            }
        }
        return add;
    }

    @Override // com.reandroid.xml.base.NodeTree
    public void add(int i, XMLNode xMLNode) {
        if (xMLNode == null || xMLNode == this) {
            return;
        }
        synchronized (this) {
            ArrayCollection<XMLNode> arrayCollection = this.mNodeList;
            if (arrayCollection == EMPTY) {
                arrayCollection = new ArrayCollection<>();
                this.mNodeList = arrayCollection;
            }
            if (arrayCollection.containsExact(xMLNode)) {
                throw new IllegalArgumentException("Duplicate node: " + xMLNode);
            }
            this.mNodeList.add(i, xMLNode);
            xMLNode.setParentNode(this);
            if (this.mNodeList.size() - this.lastTrimSize > 1000) {
                this.mNodeList.trimToSize();
                this.lastTrimSize = this.mNodeList.size();
            }
        }
    }

    public int indexOf(XMLNode xMLNode) {
        return this.mNodeList.indexOf(xMLNode);
    }

    public int indexOfExact(XMLNode xMLNode) {
        return this.mNodeList.indexOfExact(xMLNode);
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean remove(XMLNode xMLNode) {
        synchronized (this) {
            if (xMLNode != null) {
                if (this.mNodeList.remove(xMLNode)) {
                    xMLNode.setParentNode(null);
                    return true;
                }
            }
            return false;
        }
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.xml.base.NodeTree
    public XMLNode remove(int i) {
        XMLNode remove;
        synchronized (this) {
            remove = this.mNodeList.remove(i);
            if (remove != null) {
                remove.setParentNode(null);
            }
        }
        return remove;
    }

    public void move(Object obj, int i) {
        this.mNodeList.move(obj, i);
    }

    @Deprecated
    public boolean remove(Predicate<? super XMLNode> predicate) {
        throw new RuntimeException("Depreciated method");
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean removeIf(Predicate<? super XMLNode> predicate) {
        boolean removeIf;
        synchronized (this) {
            removeIf = this.mNodeList.removeIf(predicate);
        }
        return removeIf;
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean sort(Comparator<? super XMLNode> comparator) {
        boolean sortItems;
        synchronized (this) {
            sortItems = this.mNodeList.sortItems(comparator);
        }
        return sortItems;
    }

    @Override // com.reandroid.xml.base.XmlSerializable
    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        startSerialize(xmlSerializer);
        serializeChildes(xmlSerializer);
        endSerialize(xmlSerializer);
    }

    private void serializeChildes(XmlSerializer xmlSerializer) throws IOException {
        Iterator<XMLNode> it = iterator();
        while (it.hasNext()) {
            it.next().serialize(xmlSerializer);
        }
    }

    public XMLText newText(String str) {
        XMLText newText = newText();
        newText.setText(str);
        return newText;
    }

    public XMLComment newComment() {
        XMLComment xMLComment = new XMLComment();
        add((XMLNode) xMLComment);
        return xMLComment;
    }

    public XMLNamespace newNamespace(String str, String str2) {
        return new XMLNamespace(str, str2);
    }

    public XMLElement newElement(String str) {
        XMLElement newElement = newElement();
        newElement.setName(str);
        return newElement;
    }

    public XMLDocType newDocType() {
        XMLDocType xMLDocType = new XMLDocType();
        add((XMLNode) xMLDocType);
        return xMLDocType;
    }

    public XMLDocType newDocType(String str) {
        XMLDocType newDocType = newDocType();
        newDocType.setName(str);
        return newDocType;
    }

    public XMLProcessingInstruction newProcessingInstruction() {
        XMLProcessingInstruction xMLProcessingInstruction = new XMLProcessingInstruction();
        add((XMLNode) xMLProcessingInstruction);
        return xMLProcessingInstruction;
    }

    public XMLCDSect newCDSect() {
        XMLCDSect xMLCDSect = new XMLCDSect();
        add((XMLNode) xMLCDSect);
        return xMLCDSect;
    }

    public XMLElement getOrCreateElement(String str) {
        XMLElement element = getElement(str);
        return element == null ? newElement(str) : element;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x001d A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public XMLText getOrCreateFirstText(String str) {
        XMLText xMLText;
        if (size() != 0) {
            XMLNode mo7821get = mo7821get(0);
            if (mo7821get instanceof XMLText) {
                xMLText = (XMLText) mo7821get;
                xMLText.setText(str);
                return xMLText != null ? newText(str) : xMLText;
            }
        }
        xMLText = null;
        if (xMLText != null) {
        }
    }

    public XMLText getOrCreateLastText() {
        XMLNode last = getLast();
        if (last instanceof XMLText) {
            return (XMLText) last;
        }
        return newText();
    }

    public XMLNode createForEvent(int i) {
        if (i == 2) {
            return newElement();
        }
        if (i == 10) {
            return newDocType();
        }
        if (XMLText.isTextEvent(i)) {
            return getOrCreateLastText();
        }
        if (i == 9) {
            return newComment();
        }
        if (i == 8) {
            return newProcessingInstruction();
        }
        if (i == 5) {
            return newCDSect();
        }
        return null;
    }

    public XMLElement getElement(String str) {
        return (XMLElement) CollectionUtil.getFirst(getElements(str));
    }

    public Iterator<XMLElement> getElements(final String str) {
        return InstanceIterator.m195of(iterator(), XMLElement.class, new Predicate() { // from class: com.reandroid.xml.XMLNodeTree$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsName;
                equalsName = ((XMLElement) obj).equalsName(str);
                return equalsName;
            }
        });
    }

    public Iterator<? extends XMLElement> getElements() {
        return iterator(XMLElement.class);
    }

    public Iterator<? extends XMLElement> getElementsReversed() {
        return InstanceIterator.m194of(reversedIterator(), XMLElement.class);
    }

    public Iterator<? extends XMLText> getTexts() {
        return iterator(XMLText.class);
    }

    public boolean hasChildElements() {
        return !CollectionUtil.isEmpty(getElements());
    }

    public boolean hasTextNode() {
        return !CollectionUtil.isEmpty(getTexts());
    }

    @Override // com.reandroid.xml.XMLNode, com.reandroid.xml.base.XmlReader
    public void parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        onStartParse(xmlPullParser);
        parseInner(xmlPullParser);
        onEndParse(xmlPullParser);
    }

    public void parseInner(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int endEvent = getEndEvent();
        int eventType = xmlPullParser.getEventType();
        while (eventType != endEvent && eventType != 1) {
            XMLNode createForEvent = createForEvent(eventType);
            if (createForEvent != null) {
                createForEvent.parse(xmlPullParser);
            } else {
                onUnknownEvent(xmlPullParser);
            }
            eventType = xmlPullParser.getEventType();
        }
    }

    protected void onUnknownEvent(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        xmlPullParser.nextToken();
    }

    private int getEndEvent() {
        return this instanceof XMLElement ? 3 : 1;
    }
}
