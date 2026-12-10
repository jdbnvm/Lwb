package com.reandroid.arsc.chunk.xml;

import android.content.res.XmlResourceParser;
import androidx.core.os.EnvironmentCompat;
import androidx.savedstate.serialization.ClassDiscriminatorModeKt;
import com.reandroid.apkeditor.Options;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.container.WrappedBlock;
import com.reandroid.arsc.refactor.ResourceMergeOption;
import com.reandroid.arsc.value.ResTableEntry;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.xml.XMLNode;
import com.reandroid.xml.base.Node;
import java.io.IOException;
import java.util.Iterator;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public abstract class ResXmlNode extends WrappedBlock implements Node, JSONConvert<JSONObject> {
    private static final String FEATURE_INDENT_OUTPUT = "http://xmlpull.org/v1/doc/features.html#indent-output";
    public static final String JSON_encoding = ObjectsUtil.m174of("encoding");
    public static final String JSON_node_type = ObjectsUtil.m174of("node_type");
    public static final String JSON_node_type_document = ObjectsUtil.m174of("document");
    public static final String JSON_node_type_element = ObjectsUtil.m174of("element");
    public static final String JSON_node_type_text = ObjectsUtil.m174of(Options.TYPE_TEXT);
    public static final String JSON_node_type_comment = ObjectsUtil.m174of("comment");
    public static final String JSON_node_type_unknown = ObjectsUtil.m174of(EnvironmentCompat.MEDIA_UNKNOWN);
    public static final String JSON_name = ObjectsUtil.m174of("name");
    public static final String JSON_id = ObjectsUtil.m174of("id");
    public static final String JSON_comment = ObjectsUtil.m174of("comment");
    public static final String JSON_namespaces = ObjectsUtil.m174of("namespaces");
    public static final String JSON_uri = ObjectsUtil.m174of("uri");
    public static final String JSON_prefix = ObjectsUtil.m174of("prefix");
    public static final String JSON_line = ObjectsUtil.m174of("line");
    public static final String JSON_line_end = ObjectsUtil.m174of("line_end");
    public static final String JSON_attributes = ObjectsUtil.m174of("attributes");
    public static final String JSON_nodes = ObjectsUtil.m174of("nodes");
    public static final String JSON_value = ObjectsUtil.m174of(ResTableEntry.NAME_value);
    public static final String JSON_type = ObjectsUtil.m174of(ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY);

    static boolean isTextEvent(int i) {
        return i == 4 || i == 6 || i == 7 || i == 5;
    }

    abstract int autoSetLineNumber(int i);

    @Override // com.reandroid.json.JSONConvert
    public abstract void fromJson(JSONObject jSONObject);

    public int getEndLineNumber() {
        return 0;
    }

    abstract Iterator<ResXmlEvent> getParserEvents();

    public int getStartLineNumber() {
        return 0;
    }

    public boolean isComment() {
        return false;
    }

    public boolean isDocument() {
        return false;
    }

    public boolean isElement() {
        return false;
    }

    public boolean isText() {
        return false;
    }

    public boolean isUnknown() {
        return false;
    }

    abstract void linkStringReferences();

    public abstract void merge(ResXmlNode resXmlNode);

    public abstract void mergeWithName(ResourceMergeOption resourceMergeOption, ResXmlNode resXmlNode);

    abstract String nodeTypeName();

    abstract void onPreRemove();

    public abstract void parse(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException;

    public abstract void serialize(XmlSerializer xmlSerializer, boolean z) throws IOException;

    @Override // com.reandroid.json.JSONConvert
    public abstract JSONObject toJson();

    public abstract XMLNode toXml(boolean z);

    ResXmlNode(Block block) {
        super(block);
    }

    Block getChunk() {
        return getBaseBlock();
    }

    @Override // com.reandroid.xml.base.Node
    public ResXmlNode getParentNode() {
        return (ResXmlNode) getParentInstance(ResXmlNode.class);
    }

    public Iterator<ResXmlNode> getParentNodes() {
        return new ParentNodeIterator(getParentNode());
    }

    <T extends ResXmlNode> Iterator<T> visitParentNodes(Class<T> cls, Class<? extends ResXmlNode> cls2) {
        return InstanceIterator.m194of(new ParentNodeIterator(this, cls2), cls);
    }

    public ResXmlNode getPrevious() {
        ResXmlNode parentNode = getParentNode();
        if (parentNode instanceof ResXmlNodeTree) {
            return ((ResXmlNodeTree) parentNode).mo7821get(getIndex() - 1);
        }
        return null;
    }

    public ResXmlNode getNext() {
        ResXmlNode parentNode = getParentNode();
        if (parentNode instanceof ResXmlNodeTree) {
            return ((ResXmlNodeTree) parentNode).mo7821get(getIndex() + 1);
        }
        return null;
    }

    public boolean removeSelf() {
        throw new RuntimeException("Method not implemented");
    }

    public int getDepth() {
        return CollectionUtil.count(getParentNodes());
    }

    public int getLineNumber() {
        return getStartLineNumber();
    }

    public void autoSetLineNumber() {
        autoSetLineNumber(1);
    }

    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        serialize(xmlSerializer, true);
    }

    void serializeComment(XmlSerializer xmlSerializer, String str) throws IOException {
        if (str != null) {
            xmlSerializer.comment(str);
        }
    }

    public XmlPullParser getParser() {
        return new ResXmlEventParser(getParserEvents());
    }

    public XmlResourceParser getResourceParser() {
        return new ResXmlPullParser(getParserEvents());
    }

    ResXmlNode newSimilarTo(ResXmlNode resXmlNode) {
        throw new RuntimeException("Method not implemented");
    }

    static void setIndent(XmlSerializer xmlSerializer, boolean z) {
        try {
            xmlSerializer.setFeature("http://xmlpull.org/v1/doc/features.html#indent-output", z);
        } catch (Throwable unused) {
        }
    }

    static class ParentNodeIterator implements Iterator<ResXmlNode> {
        private ResXmlNode parentNode;
        private final Class<? extends ResXmlNode> upperBoundClass;

        public ParentNodeIterator(ResXmlNode resXmlNode, Class<? extends ResXmlNode> cls) {
            if (resXmlNode != null && cls != null && cls.isInstance(resXmlNode)) {
                resXmlNode = null;
            }
            this.parentNode = resXmlNode;
            this.upperBoundClass = cls;
        }

        public ParentNodeIterator(ResXmlNode resXmlNode) {
            this(resXmlNode, null);
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.parentNode != null;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public ResXmlNode next() {
            ResXmlNode resXmlNode = this.parentNode;
            ResXmlNode parentNode = resXmlNode.getParentNode();
            Class<? extends ResXmlNode> cls = this.upperBoundClass;
            if (parentNode != null && cls != null && cls.isInstance(parentNode)) {
                parentNode = null;
            }
            this.parentNode = parentNode;
            return resXmlNode;
        }
    }
}
