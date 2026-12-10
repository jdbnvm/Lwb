package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.refactor.ResourceMergeOption;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONException;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.SingleIterator;
import com.reandroid.xml.base.NodeTree;
import java.io.IOException;
import java.util.AbstractList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.function.Predicate;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public abstract class ResXmlNodeTree extends ResXmlNode implements NodeTree<ResXmlNode> {
    private List<ResXmlNode> CHILD_NODES;
    private ResXmlNode PARENT_NODE;

    abstract ResXmlNodeList getNodeList();

    public abstract ResXmlNode newDocument();

    public abstract ResXmlNode newElement();

    public abstract ResXmlNode newText();

    ResXmlNode newUnknown() {
        return null;
    }

    ResXmlNode newUnknown(ChunkType chunkType) {
        return null;
    }

    ResXmlNodeTree(Block block) {
        super(block);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.xml.base.NodeTree
    /* renamed from: get */
    public ResXmlNode mo7821get(int i) {
        return getNodeList().get(i);
    }

    @Override // com.reandroid.xml.base.NodeTree
    public int size() {
        return getNodeList().size();
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    @Override // com.reandroid.xml.base.NodeTree
    public Iterator<? extends ResXmlNode> iterator() {
        return getNodeList().iterator();
    }

    public <T extends ResXmlNode> Iterator<T> recursive(Class<T> cls) {
        return InstanceIterator.m194of(recursive(), cls);
    }

    public <T extends ResXmlNode> Iterator<T> recursive(Class<T> cls, Predicate<? super T> predicate) {
        return InstanceIterator.m195of(recursive(), cls, predicate);
    }

    public Iterator<ResXmlNode> recursive() {
        return new IterableIterator<ResXmlNode, ResXmlNode>(iterator()) { // from class: com.reandroid.arsc.chunk.xml.ResXmlNodeTree.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<ResXmlNode> iterator(ResXmlNode resXmlNode) {
                if (resXmlNode instanceof ResXmlNodeTree) {
                    return CombiningIterator.singleOne(resXmlNode, ((ResXmlNodeTree) resXmlNode).recursive());
                }
                return SingleIterator.m208of(resXmlNode);
            }
        };
    }

    public Iterator<ResXmlNode> reversedIterator() {
        return getNodeList().reversedIterator();
    }

    public Iterator<ResXmlNode> reversedRecursive() {
        return new IterableIterator<ResXmlNode, ResXmlNode>(reversedIterator()) { // from class: com.reandroid.arsc.chunk.xml.ResXmlNodeTree.2
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<ResXmlNode> iterator(ResXmlNode resXmlNode) {
                if (resXmlNode instanceof ResXmlNodeTree) {
                    return CombiningIterator.two(((ResXmlNodeTree) resXmlNode).reversedRecursive(), SingleIterator.m208of(resXmlNode));
                }
                return SingleIterator.m208of(resXmlNode);
            }
        };
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean add(ResXmlNode resXmlNode) {
        return getNodeList().add(resXmlNode);
    }

    @Override // com.reandroid.xml.base.NodeTree
    public void add(int i, ResXmlNode resXmlNode) {
        getNodeList().add(i, resXmlNode);
    }

    public int indexOf(ResXmlNode resXmlNode) {
        return getNodeList().indexOf(resXmlNode);
    }

    public void moveTo(ResXmlNode resXmlNode, int i) {
        getNodeList().moveTo(resXmlNode, i);
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean remove(ResXmlNode resXmlNode) {
        return getNodeList().remove((ResXmlNodeList) resXmlNode);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.xml.base.NodeTree
    public ResXmlNode remove(int i) {
        return getNodeList().remove(i);
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean removeIf(Predicate<? super ResXmlNode> predicate) {
        return getNodeList().removeIf(predicate);
    }

    public int countIf(Predicate<? super ResXmlNode> predicate) {
        return getNodeList().countIf(predicate);
    }

    @Override // com.reandroid.xml.base.NodeTree
    public boolean sort(Comparator<? super ResXmlNode> comparator) {
        return getNodeList().sort(comparator);
    }

    @Override // com.reandroid.xml.base.NodeTree
    public void clear() {
        getNodeList().clearChildes();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public boolean removeSelf() {
        ResXmlNodeTree parentNode = getParentNode();
        if (parentNode != null) {
            return parentNode.remove((ResXmlNode) this);
        }
        return false;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.xml.base.Node
    public ResXmlNodeTree getParentNode() {
        return (ResXmlNodeTree) super.getParentNode();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    void onPreRemove() {
        clear();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    ResXmlNode newSimilarTo(ResXmlNode resXmlNode) {
        if (resXmlNode.isElement()) {
            return newElement();
        }
        if (resXmlNode.isText() || resXmlNode.isComment()) {
            return newText();
        }
        if (resXmlNode.isDocument()) {
            return newDocument();
        }
        if (resXmlNode.isUnknown()) {
            return newUnknown();
        }
        throw new RuntimeException("Unknown node class: " + resXmlNode.getClass());
    }

    ResXmlNode newForNodeJson(JSONObject jSONObject) {
        String string = jSONObject.getString(JSON_node_type);
        if (JSON_node_type_unknown.equals(string)) {
            return newUnknown(ChunkType.get((short) jSONObject.optInt(JSON_type, 0)));
        }
        return newForNodeTypeName(string);
    }

    ResXmlNode newForNodeTypeName(String str) {
        if (JSON_node_type_element.equals(str)) {
            return newElement();
        }
        if (JSON_node_type_document.equals(str)) {
            return newDocument();
        }
        if (JSON_node_type_text.equals(str) || JSON_node_type_comment.equals(str)) {
            return newText();
        }
        throw new JSONException("Unknown node type name: " + str);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void merge(ResXmlNode resXmlNode) {
        if (resXmlNode != this) {
            Iterator<? extends ResXmlNode> it = ((ResXmlNodeTree) resXmlNode).iterator();
            while (it.hasNext()) {
                ResXmlNode next = it.next();
                newSimilarTo(next).merge(next);
            }
        }
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void mergeWithName(ResourceMergeOption resourceMergeOption, ResXmlNode resXmlNode) {
        Iterator<? extends ResXmlNode> it = ((ResXmlNodeTree) resXmlNode).iterator();
        while (it.hasNext()) {
            ResXmlNode next = it.next();
            newSimilarTo(next).mergeWithName(resourceMergeOption, next);
        }
    }

    void serializeNodes(XmlSerializer xmlSerializer, boolean z) throws IOException {
        Iterator<? extends ResXmlNode> it = iterator();
        while (it.hasNext()) {
            it.next().serialize(xmlSerializer, z);
        }
    }

    JSONArray nodesToJson() {
        Iterator<? extends ResXmlNode> it = iterator();
        JSONArray jSONArray = null;
        while (it.hasNext()) {
            JSONObject json = it.next().toJson();
            if (json != null) {
                if (jSONArray == null) {
                    jSONArray = new JSONArray();
                }
                jSONArray.put(json);
            }
        }
        return jSONArray;
    }

    void nodesFromJson(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray(JSON_nodes);
        if (optJSONArray != null) {
            int length = optJSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObject2 = optJSONArray.getJSONObject(i);
                if (!jSONObject2.has(JSON_node_type)) {
                    throw new JSONException("Missing: " + JSON_node_type);
                }
                newForNodeJson(jSONObject2).fromJson(jSONObject2);
            }
        }
    }

    void touchChildNodesForDebug() {
        this.PARENT_NODE = getParentNode();
        if (this.CHILD_NODES == null) {
            this.CHILD_NODES = new AbstractList<ResXmlNode>() { // from class: com.reandroid.arsc.chunk.xml.ResXmlNodeTree.3
                @Override // java.util.AbstractList, java.util.List
                public ResXmlNode get(int i) {
                    return ResXmlNodeTree.this.mo7821get(i);
                }

                @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
                public int size() {
                    return ResXmlNodeTree.this.size();
                }
            };
        }
    }

    @Override // com.reandroid.arsc.container.WrappedBlock
    public String toString() {
        touchChildNodesForDebug();
        return super.toString();
    }
}
