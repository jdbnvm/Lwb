package com.reandroid.arsc.coder.xml;

import com.reandroid.arsc.item.StringItem;
import java.io.IOException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public interface XmlStringDecoder {
    String decodeAttributeValue(StringItem stringItem);

    void serializeText(StringItem stringItem, XmlSerializer xmlSerializer) throws IOException;
}
