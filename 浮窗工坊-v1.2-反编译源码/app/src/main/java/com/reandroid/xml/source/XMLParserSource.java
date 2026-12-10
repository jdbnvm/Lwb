package com.reandroid.xml.source;

import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public interface XMLParserSource {
    XmlPullParser getParser() throws XmlPullParserException;

    String getPath();
}
