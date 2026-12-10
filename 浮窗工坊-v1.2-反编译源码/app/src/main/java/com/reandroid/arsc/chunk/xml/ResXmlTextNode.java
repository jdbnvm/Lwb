package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.coder.XmlSanitizer;
import com.reandroid.arsc.refactor.ResourceMergeOption;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import com.reandroid.xml.XMLComment;
import com.reandroid.xml.XMLNode;
import com.reandroid.xml.XMLText;
import com.reandroid.xml.XMLUtil;
import com.reandroid.xml.base.Text;
import java.io.IOException;
import java.util.Iterator;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class ResXmlTextNode extends ResXmlNode implements Text {
    private String mIndentText;

    public ResXmlTextNode() {
        super(new ResXmlTextChunk());
    }

    public boolean isEmpty() {
        return StringsUtil.isEmpty(getText());
    }

    public boolean isBlank() {
        return StringsUtil.isBlank(getText());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public ResXmlTextChunk getChunk() {
        return (ResXmlTextChunk) super.getChunk();
    }

    public boolean isIndent() {
        return !hasComment() && isIndent(getText());
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    int autoSetLineNumber(int i) {
        int countChar;
        if (isComment()) {
            countChar = i + 1;
        } else {
            String text = getText();
            if (isIndent(text) && isNextElement()) {
                countChar = i;
                i++;
            } else {
                countChar = StringsUtil.countChar(text, '\n') + i;
            }
        }
        setLineNumber(i);
        return countChar;
    }

    private boolean isNextElement() {
        ResXmlNodeTree parentNode = getParentNode();
        if (parentNode != null) {
            return parentNode.mo7821get(getIndex() + 1) instanceof ResXmlElement;
        }
        return false;
    }

    public String getComment() {
        return getChunk().getComment();
    }

    public void setComment(String str) {
        getChunk().setComment(str);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    Iterator<ResXmlEvent> getParserEvents() {
        if (isComment()) {
            return SingleIterator.m208of(ResXmlEvent.comment(this));
        }
        if (hasComment()) {
            return CombiningIterator.singleOne(ResXmlEvent.comment(this), SingleIterator.m208of(ResXmlEvent.text(this)));
        }
        return SingleIterator.m208of(ResXmlEvent.text(this));
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.xml.base.Node
    public ResXmlNodeTree getParentNode() {
        return (ResXmlNodeTree) super.getParentNode();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public int getStartLineNumber() {
        return getChunk().getLineNumber();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public int getEndLineNumber() {
        int startLineNumber = getStartLineNumber();
        return !isIndent() ? startLineNumber + StringsUtil.countChar(getText(), '\n') : startLineNumber;
    }

    @Override // com.reandroid.xml.base.Node
    public void setLineNumber(int i) {
        getChunk().setLineNumber(i);
    }

    @Override // com.reandroid.xml.base.Text
    public String getText() {
        return getChunk().getText();
    }

    @Override // com.reandroid.xml.base.Text
    public void setText(String str) {
        getChunk().setText(str);
        this.mIndentText = null;
    }

    public void append(String str) {
        String text = getText();
        if (text == null || text.length() == 0) {
            text = this.mIndentText;
        }
        if (text == null) {
            if (isIndent(str)) {
                this.mIndentText = str;
                return;
            }
        } else {
            str = text + str;
        }
        setText(str);
    }

    @Override // com.reandroid.arsc.container.WrappedBlock, com.reandroid.arsc.base.Block
    public boolean isNull() {
        return getChunk().isNull();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public boolean removeSelf() {
        ResXmlNodeTree parentNode = getParentNode();
        if (parentNode != null) {
            return parentNode.remove((ResXmlNode) this);
        }
        return false;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    void onPreRemove() {
        getChunk().onPreRemove();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    void linkStringReferences() {
        getChunk().linkStringReferences();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void serialize(XmlSerializer xmlSerializer, boolean z) throws IOException {
        String text;
        serializeComment(xmlSerializer, getComment());
        if (!isText() || (text = getText()) == null) {
            return;
        }
        xmlSerializer.text(text);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.xml.base.XmlReader
    public void parse(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        setLineNumber(xmlPullParser.getLineNumber());
        if (xmlPullParser.getEventType() == 9) {
            setComment(xmlPullParser.getText());
            xmlPullParser.nextToken();
        } else {
            if (!isTextEvent(xmlPullParser.getEventType())) {
                throw new XmlPullParserException("Expecting text events, but found: " + XMLUtil.toEventName(xmlPullParser.getEventType()) + ", " + xmlPullParser.getPositionDescription());
            }
            while (isTextEvent(xmlPullParser.getEventType())) {
                append(XmlSanitizer.unEscapeUnQuote(xmlPullParser.getText()));
                xmlPullParser.nextToken();
            }
            if (isNull()) {
                removeSelf();
            }
        }
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public XMLNode toXml(boolean z) {
        if (isComment()) {
            return new XMLComment(getComment());
        }
        return new XMLText(getText());
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void merge(ResXmlNode resXmlNode) {
        if (resXmlNode == this) {
            return;
        }
        ResXmlTextNode resXmlTextNode = (ResXmlTextNode) resXmlNode;
        setText(resXmlTextNode.getText());
        setComment(resXmlTextNode.getComment());
        setLineNumber(resXmlTextNode.getLineNumber());
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void mergeWithName(ResourceMergeOption resourceMergeOption, ResXmlNode resXmlNode) {
        merge(resXmlNode);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public boolean isText() {
        return !isComment();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public boolean isComment() {
        return hasComment() && isEmpty();
    }

    public boolean hasComment() {
        return !StringsUtil.isEmpty(getComment());
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    String nodeTypeName() {
        if (isComment()) {
            return JSON_node_type_comment;
        }
        return JSON_node_type_text;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(JSON_node_type, nodeTypeName());
        jSONObject.put(JSON_line, getLineNumber());
        if (isText()) {
            jSONObject.put(JSON_value, getText());
        }
        jSONObject.put(JSON_comment, getComment());
        return jSONObject;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setText(jSONObject.optString(JSON_value, null));
        setComment(jSONObject.optString(JSON_comment, null));
        setLineNumber(jSONObject.optInt(JSON_line));
    }

    @Override // com.reandroid.arsc.container.WrappedBlock
    public String toString() {
        if (isText()) {
            String text = getText();
            return text == null ? "null" : text;
        }
        return "<!--" + getComment() + "-->";
    }

    private static boolean isIndent(String str) {
        int length;
        if (str == null || (length = str.length()) == 0) {
            return true;
        }
        if (str.charAt(0) != '\n') {
            return false;
        }
        for (int i = 1; i < length; i++) {
            if (!StringsUtil.isWhiteSpace(str.charAt(i))) {
                return false;
            }
        }
        return true;
    }
}
