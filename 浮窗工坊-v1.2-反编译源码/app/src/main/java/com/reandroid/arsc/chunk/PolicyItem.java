package com.reandroid.arsc.chunk;

import androidx.savedstate.serialization.ClassDiscriminatorModeKt;
import com.reandroid.apk.xmlencoder.EncodeException;
import com.reandroid.arsc.coder.CoderUnknownReferenceId;
import com.reandroid.arsc.coder.EncodeResult;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.xml.XMLUtil;
import java.io.IOException;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class PolicyItem extends IntegerItem {
    public static final String ATTR_name = ObjectsUtil.m174of("name");
    public static final String ATTR_type = ObjectsUtil.m174of(ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY);
    public static final String TAG_item = ObjectsUtil.m174of("item");

    public ResourceEntry getResourceEntry() {
        PackageBlock packageBlock = (PackageBlock) getParentInstance(PackageBlock.class);
        if (packageBlock != null) {
            return packageBlock.getResource(get());
        }
        return null;
    }

    public void parse(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        EncodeResult encode;
        String str = ATTR_name;
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (StringsUtil.isEmpty(attributeValue)) {
            throw new EncodeException(xmlPullParser, "Missing attribute '" + str + "'");
        }
        String attributeValue2 = xmlPullParser.getAttributeValue(null, ATTR_type);
        if (StringsUtil.isEmpty(attributeValue2) && (encode = CoderUnknownReferenceId.INS.encode(attributeValue)) != null) {
            set(encode.value);
            skipToEnd(xmlPullParser);
            return;
        }
        PackageBlock packageBlock = (PackageBlock) getParentInstance(PackageBlock.class);
        ResourceEntry resource = packageBlock.getResource(attributeValue2, attributeValue);
        if (resource == null) {
            resource = packageBlock.getTableBlock().getResource((String) null, attributeValue2, attributeValue);
        }
        if (resource == null) {
            throw new EncodeException(xmlPullParser, "Unknown policy item: type = " + attributeValue2 + ", name = " + attributeValue + "");
        }
        set(resource.getResourceId());
        skipToEnd(xmlPullParser);
    }

    private void skipToEnd(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        xmlPullParser.next();
        XMLUtil.ensureTag(xmlPullParser);
        if (xmlPullParser.getEventType() == 3) {
            xmlPullParser.next();
            XMLUtil.ensureTag(xmlPullParser);
        }
    }

    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        String str = TAG_item;
        xmlSerializer.startTag(null, str);
        ResourceEntry resourceEntry = getResourceEntry();
        String str2 = ATTR_type;
        if (resourceEntry != null) {
            xmlSerializer.attribute(null, str2, resourceEntry.getType());
            xmlSerializer.attribute(null, ATTR_name, resourceEntry.getName());
        } else {
            xmlSerializer.attribute(null, str2, "");
            xmlSerializer.attribute(null, ATTR_name, CoderUnknownReferenceId.INS.decode(get()));
        }
        xmlSerializer.endTag(null, str);
    }

    public int hashCode() {
        return get();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        return (obj instanceof PolicyItem) && get() == ((PolicyItem) obj).get();
    }

    @Override // com.reandroid.arsc.item.IntegerItem
    public String toString() {
        ResourceEntry resourceEntry = getResourceEntry();
        if (resourceEntry != null) {
            return resourceEntry.buildReference((PackageBlock) getParentInstance(PackageBlock.class));
        }
        return toHex();
    }
}
