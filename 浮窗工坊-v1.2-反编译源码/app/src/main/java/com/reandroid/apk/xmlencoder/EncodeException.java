package com.reandroid.apk.xmlencoder;

import com.reandroid.xml.XMLUtil;
import org.xmlpull.p020v1.XmlPullParser;

/* loaded from: classes2.dex */
public class EncodeException extends IllegalArgumentException {
    public EncodeException(String str) {
        super(str);
    }

    public EncodeException(XmlPullParser xmlPullParser, String str) {
        this(XMLUtil.getSimplePositionDescription(xmlPullParser) + "\n" + str);
    }

    public EncodeException(String str, Throwable th) {
        super(str, th);
    }
}
