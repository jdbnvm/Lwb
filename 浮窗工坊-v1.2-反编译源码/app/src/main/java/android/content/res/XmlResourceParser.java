package android.content.res;

import android.util.AttributeSet;
import org.xmlpull.p020v1.XmlPullParser;

/* loaded from: classes2.dex */
public interface XmlResourceParser extends XmlPullParser, AttributeSet, AutoCloseable {
    @Override // java.lang.AutoCloseable
    void close();

    @Override // org.xmlpull.p020v1.XmlPullParser, android.util.AttributeSet
    String getAttributeNamespace(int i);
}
