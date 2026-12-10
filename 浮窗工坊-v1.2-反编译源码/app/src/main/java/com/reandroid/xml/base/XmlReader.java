package com.reandroid.xml.base;

import java.io.IOException;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public interface XmlReader {
    void parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException;
}
