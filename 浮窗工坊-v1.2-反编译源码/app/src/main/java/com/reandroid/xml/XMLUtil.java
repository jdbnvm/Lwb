package com.reandroid.xml;

import com.reandroid.apk.XmlHelper;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.xml.kxml2.KXmlParser;
import com.reandroid.xml.kxml2.KXmlSerializer;
import java.io.Closeable;
import java.io.IOException;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XMLUtil {
    public static String[] EVENT_TYPES;
    public static final String FEATURE_INDENT_OUTPUT;
    public static final String FEATURE_RELAXED;
    public static final boolean KEEP_CHARSET_ENCODING;
    public static final String PROPERTY_LOCATION;
    public static final String PROPERTY_XMLDECL_STANDALONE;
    public static final String PROPERTY_XMLDECL_VERSION;

    static {
        KEEP_CHARSET_ENCODING = System.getProperty("com.reandroid.xml.KeepCharsetEncoding") != null;
        PROPERTY_XMLDECL_VERSION = ObjectsUtil.m174of("http://xmlpull.org/v1/doc/properties.html#xmldecl-version");
        PROPERTY_XMLDECL_STANDALONE = ObjectsUtil.m174of("http://xmlpull.org/v1/doc/properties.html#xmldecl-standalone");
        FEATURE_INDENT_OUTPUT = ObjectsUtil.m174of(XmlHelper.FEATURE_INDENT);
        PROPERTY_LOCATION = ObjectsUtil.m174of("http://xmlpull.org/v1/doc/properties.html#location");
        FEATURE_RELAXED = ObjectsUtil.m174of("http://xmlpull.org/v1/doc/features.html#relaxed");
        EVENT_TYPES = new String[]{"START_DOCUMENT", "END_DOCUMENT", "START_TAG", "END_TAG", "TEXT", "CDSECT", "ENTITY_REF", "IGNORABLE_WHITESPACE", "PROCESSING_INSTRUCTION", "COMMENT", "DOCDECL"};
    }

    public static void expectEvent(XmlPullParser xmlPullParser, int i) throws XmlPullParserException {
        int eventType = xmlPullParser.getEventType();
        if (eventType != i) {
            throw new XmlPullParserException("Expecting event: " + toEventName(i) + ", but found: " + toEventName(eventType));
        }
    }

    public static String decodeEntityRef(String str) {
        int parseInt;
        if (str == null || str.length() == 0) {
            return str;
        }
        if (str.equals("lt")) {
            return "<";
        }
        if (str.equals("gt")) {
            return ">";
        }
        if (str.equals("amp")) {
            return "&";
        }
        if (str.equals("quote")) {
            return "\"";
        }
        if (str.equals("apos")) {
            return "'";
        }
        if (!str.startsWith("#")) {
            return str;
        }
        if (str.startsWith("#x")) {
            parseInt = Integer.parseInt(str.substring(2), 16);
        } else {
            parseInt = Integer.parseInt(str.substring(1));
        }
        return new StringBuilder().appendCodePoint(parseInt).toString();
    }

    public static String splitName(String str) {
        if (str == null) {
            return null;
        }
        int lastIndexOf = str.lastIndexOf(58);
        if (lastIndexOf >= 0) {
            str = str.substring(lastIndexOf + 1);
        }
        String trim = str.trim();
        if (trim.length() == 0) {
            return null;
        }
        return trim;
    }

    public static String splitPrefix(String str) {
        int indexOf;
        if (str != null && (indexOf = str.indexOf(58)) > 0) {
            return str.substring(0, indexOf);
        }
        return null;
    }

    public static int ensureStartTag(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        int eventType = xmlPullParser.getEventType();
        while (eventType != 2 && eventType != 1) {
            eventType = xmlPullParser.next();
        }
        return eventType;
    }

    public static int ensureTag(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        int eventType = xmlPullParser.getEventType();
        while (eventType != 2 && eventType != 3 && eventType != 1) {
            eventType = xmlPullParser.next();
        }
        return eventType;
    }

    public static boolean isEmpty(String str) {
        return str == null || str.length() == 0;
    }

    public static String escapeXmlChars(String str) {
        return escapeXmlChars(str, false);
    }

    public static String escapeXmlChars(String str, boolean z) {
        if (str == null) {
            return null;
        }
        int length = str.length();
        if (length == 0) {
            return str;
        }
        StringBuilder sb = new StringBuilder(length + 16);
        int i = 0;
        while (i < length) {
            char charAt = str.charAt(i);
            if (charAt == '\n' || charAt == '\r' || charAt == '\t') {
                if (z) {
                    appendCodePoint(sb, charAt);
                } else {
                    sb.append(charAt);
                }
            } else if (charAt == '&') {
                sb.append("&amp;");
            } else if (charAt == '<') {
                sb.append("&lt;");
            } else if (charAt == '>') {
                sb.append("&gt;");
            } else if ((charAt >= ' ' && charAt <= 55295) || (charAt >= 57344 && charAt <= 65533)) {
                sb.append(charAt);
            } else if (Character.isHighSurrogate(charAt) && i < length - 1) {
                i++;
                appendCodePoint(sb, Character.toCodePoint(charAt, str.charAt(i)));
            } else {
                appendCodePoint(sb, charAt);
            }
            i++;
        }
        return sb.toString();
    }

    private static void appendCodePoint(StringBuilder sb, int i) {
        sb.append("&#");
        sb.append(i);
        sb.append(";");
    }

    public static String toEventName(int i) {
        String[] strArr = EVENT_TYPES;
        if (i < 0 || i >= strArr.length) {
            return String.valueOf(i);
        }
        return strArr[i];
    }

    public static boolean getFeatureSafe(XmlPullParser xmlPullParser, String str, boolean z) {
        try {
            return xmlPullParser.getFeature(str);
        } catch (Throwable unused) {
            return z;
        }
    }

    public static void setFeatureSafe(XmlPullParser xmlPullParser, String str, boolean z) {
        try {
            xmlPullParser.setFeature(str, z);
        } catch (Throwable unused) {
        }
    }

    public static void setFeatureSafe(XmlSerializer xmlSerializer, String str, boolean z) {
        try {
            xmlSerializer.setFeature(str, z);
        } catch (Throwable unused) {
        }
    }

    public static Object getPropertySafe(XmlPullParser xmlPullParser, String str) {
        try {
            return xmlPullParser.getProperty(str);
        } catch (Throwable unused) {
            return null;
        }
    }

    public static void close(XmlSerializer xmlSerializer) {
        if (xmlSerializer instanceof XmlSerializerWrapper) {
            close(((XmlSerializerWrapper) xmlSerializer).getBaseSerializer());
            return;
        }
        if (xmlSerializer != null) {
            try {
                xmlSerializer.flush();
            } catch (IOException unused) {
            }
            if (xmlSerializer instanceof Closeable) {
                try {
                    ((Closeable) xmlSerializer).close();
                } catch (IOException unused2) {
                }
            }
        }
    }

    public static Object getLocation(XmlPullParser xmlPullParser) {
        try {
            return xmlPullParser.getProperty(PROPERTY_LOCATION);
        } catch (Throwable unused) {
            return null;
        }
    }

    public static void setLocation(XmlPullParser xmlPullParser, Object obj) {
        try {
            xmlPullParser.setProperty(PROPERTY_LOCATION, obj);
        } catch (Throwable unused) {
        }
    }

    public static String getSimplePositionDescription(XmlPullParser xmlPullParser) {
        if (xmlPullParser instanceof KXmlParser) {
            return ((KXmlParser) xmlPullParser).getSimplePositionDescription();
        }
        if (xmlPullParser != null) {
            return xmlPullParser.getPositionDescription();
        }
        return null;
    }

    public static boolean hasFeatureRelaxed(XmlPullParser xmlPullParser) {
        return getFeatureSafe(xmlPullParser, FEATURE_RELAXED, false);
    }

    public static void setFeatureRelaxed(XmlPullParser xmlPullParser, boolean z) {
        setFeatureSafe(xmlPullParser, FEATURE_RELAXED, z);
    }

    public static KXmlSerializer getKXmlSerializer(XmlSerializer xmlSerializer) {
        if (xmlSerializer instanceof KXmlSerializer) {
            return (KXmlSerializer) xmlSerializer;
        }
        if (xmlSerializer instanceof XmlSerializerWrapper) {
            return getKXmlSerializer(((XmlSerializerWrapper) xmlSerializer).getBaseSerializer());
        }
        return null;
    }
}
