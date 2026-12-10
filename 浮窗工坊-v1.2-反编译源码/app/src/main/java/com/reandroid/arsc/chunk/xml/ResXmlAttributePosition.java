package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.item.ShortItem;
import com.reandroid.utils.ObjectsUtil;

/* loaded from: classes2.dex */
public class ResXmlAttributePosition extends ShortItem {
    private ResXmlAttribute mAttribute;
    private final int type;
    public static final int TYPE_ID = ObjectsUtil.m171of(0);
    public static final int TYPE_CLASS = ObjectsUtil.m171of(1);
    public static final int TYPE_STYLE = ObjectsUtil.m171of(2);

    public ResXmlAttributePosition(int i) {
        this.type = i;
    }

    public int getPosition() {
        return get() - 1;
    }

    public void setPosition(int i) {
        writePosition(i);
        pullAttribute(true);
    }

    public ResXmlAttribute getAttribute() {
        return this.mAttribute;
    }

    public void setAttribute(ResXmlAttribute resXmlAttribute) {
        this.mAttribute = resXmlAttribute;
        writePosition(resXmlAttribute != null ? resXmlAttribute.getIndex() : -1);
    }

    public void computePosition() {
        ResXmlAttributeArray attributeArray = getAttributeArray();
        setAttribute(attributeArray != null ? computePosition(attributeArray) : null);
    }

    private ResXmlAttribute computePosition(ResXmlAttributeArray resXmlAttributeArray) {
        int type = type();
        if (type == TYPE_ID) {
            return resXmlAttributeArray.searchAttributeByResourceId(ResXmlAttribute.ATTRIBUTE_RESOURCE_ID_id);
        }
        if (type == TYPE_CLASS) {
            return resXmlAttributeArray.searchAttributeByName(ResXmlAttribute.ATTRIBUTE_NAME_CLASS);
        }
        if (type == TYPE_STYLE) {
            return resXmlAttributeArray.searchAttributeByName(ResXmlAttribute.ATTRIBUTE_NAME_STYLE);
        }
        throw new RuntimeException("Unknown position type: " + type);
    }

    public void clear() {
        this.mAttribute = null;
        writePosition(-1);
    }

    public void refresh() {
        ResXmlAttribute resXmlAttribute = this.mAttribute;
        if (isInvalidAttribute(resXmlAttribute)) {
            clear();
        } else {
            writePosition(resXmlAttribute.getIndex());
        }
    }

    void linkAttribute() {
        pullAttribute(false);
    }

    private void writePosition(int i) {
        if (i < -1 || i > 65534) {
            throw new IndexOutOfBoundsException("Attribute position " + i + " out of range, must be between -1 to 65534");
        }
        set(i + 1);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void pullAttribute(boolean z) {
        int position = getPosition();
        if (position >= 0) {
            ResXmlAttributeArray attributeArray = getAttributeArray();
            r1 = attributeArray != null ? (ResXmlAttribute) attributeArray.get(position) : null;
            if (z && r1 == null) {
                if (attributeArray == null) {
                    throw new IllegalArgumentException("Unable to find attributes array, could be removed or uninitialized element");
                }
                throw new IndexOutOfBoundsException("Position " + position + " out of range, for " + attributeArray.size());
            }
        }
        this.mAttribute = r1;
    }

    private ResXmlAttributeArray getAttributeArray() {
        ResXmlStartElement resXmlStartElement = (ResXmlStartElement) getParentInstance(ResXmlStartElement.class);
        if (resXmlStartElement != null) {
            return resXmlStartElement.getResXmlAttributeArray();
        }
        return (ResXmlAttributeArray) ObjectsUtil.getNull();
    }

    void fixName() {
        int type = type();
        if (type == TYPE_CLASS) {
            fixName(ResXmlAttribute.ATTRIBUTE_NAME_CLASS);
        } else if (type == TYPE_STYLE) {
            fixName(ResXmlAttribute.ATTRIBUTE_NAME_STYLE);
        }
    }

    private void fixName(String str) {
        ResXmlAttribute resXmlAttribute = this.mAttribute;
        if (resXmlAttribute == null || str.equals(resXmlAttribute.getName())) {
            return;
        }
        resXmlAttribute.setName(str);
    }

    public int type() {
        return this.type;
    }

    @Override // com.reandroid.arsc.item.ShortItem
    public String toString() {
        return getPosition() + " (" + this.mAttribute + ")";
    }

    private static boolean isInvalidAttribute(ResXmlAttribute resXmlAttribute) {
        return resXmlAttribute == null || resXmlAttribute.isNull() || resXmlAttribute.isUndefined() || resXmlAttribute.getParent() == null;
    }

    public static int getPositionType(ResXmlAttribute resXmlAttribute) {
        int nameId = resXmlAttribute.getNameId();
        if (nameId != 0) {
            if (nameId == ResXmlAttribute.ATTRIBUTE_RESOURCE_ID_id) {
                return TYPE_ID;
            }
            return -1;
        }
        if (ResXmlAttribute.ATTRIBUTE_NAME_CLASS.equals(resXmlAttribute.getName())) {
            return TYPE_CLASS;
        }
        if (ResXmlAttribute.ATTRIBUTE_NAME_STYLE.equals(resXmlAttribute.getName())) {
            return TYPE_STYLE;
        }
        return -1;
    }
}
