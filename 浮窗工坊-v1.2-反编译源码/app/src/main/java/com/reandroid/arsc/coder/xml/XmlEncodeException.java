package com.reandroid.arsc.coder.xml;

import com.reandroid.xml.XMLUtil;
import java.io.IOException;
import org.xmlpull.p020v1.XmlPullParser;

/* loaded from: classes2.dex */
public class XmlEncodeException extends IOException {
    public XmlEncodeException(String str) {
        super(str);
    }

    public XmlEncodeException(XmlPullParser xmlPullParser, String str) {
        this(XMLUtil.getSimplePositionDescription(xmlPullParser) + "\n" + str);
    }
}
