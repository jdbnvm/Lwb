package com.reandroid.xml;

import com.reandroid.dex.sections.Marker;
import com.reandroid.xml.base.XmlReader;
import com.reandroid.xml.base.XmlSerializable;
import java.io.IOException;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XMLDocDeclaration implements XmlReader, XmlSerializable {
    private String encoding;
    private Boolean standalone;
    private String version;

    public Object get(String str) {
        if (Marker.VERSION.equals(str) || XMLUtil.PROPERTY_XMLDECL_VERSION.equals(str)) {
            return getVersion();
        }
        if ("encoding".equals(str)) {
            return encoding();
        }
        if ("standalone".equals(str) || XMLUtil.PROPERTY_XMLDECL_STANDALONE.equals(str)) {
            return standalone();
        }
        return null;
    }

    public void set(String str, Object obj) {
        if (Marker.VERSION.equals(str) || XMLUtil.PROPERTY_XMLDECL_VERSION.equals(str)) {
            version((String) obj);
            return;
        }
        if ("encoding".equals(str)) {
            encoding((String) obj);
        } else if ("standalone".equals(str) || XMLUtil.PROPERTY_XMLDECL_STANDALONE.equals(str)) {
            standalone((Boolean) obj);
        }
    }

    public String version() {
        return this.version;
    }

    public void version(String str) {
        this.version = str;
    }

    public String getVersion() {
        String version = version();
        return (version == null && isValid()) ? "1.0" : version;
    }

    public String encoding() {
        return this.encoding;
    }

    public void encoding(String str) {
        this.encoding = str;
    }

    public Boolean standalone() {
        return this.standalone;
    }

    public void standalone(Boolean bool) {
        this.standalone = bool;
    }

    public boolean isValid() {
        return (version() == null && encoding() == null && standalone() == null) ? false : true;
    }

    public void clear() {
        version(null);
        encoding(null);
        standalone(null);
    }

    @Override // com.reandroid.xml.base.XmlSerializable
    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        if (isValid()) {
            xmlSerializer.startDocument(encoding(), standalone());
        }
    }

    @Override // com.reandroid.xml.base.XmlReader
    public void parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        clear();
        if (xmlPullParser.getEventType() == 0) {
            xmlPullParser.nextToken();
        }
        version((String) XMLUtil.getPropertySafe(xmlPullParser, XMLUtil.PROPERTY_XMLDECL_VERSION));
        encoding(xmlPullParser.getInputEncoding());
        standalone((Boolean) XMLUtil.getPropertySafe(xmlPullParser, XMLUtil.PROPERTY_XMLDECL_STANDALONE));
    }

    public String toString() {
        if (!isValid()) {
            return null;
        }
        StringBuilder sb = new StringBuilder("<?xml version='");
        sb.append(getVersion());
        sb.append("'");
        String encoding = encoding();
        if (encoding != null) {
            sb.append(" encoding='");
            sb.append(encoding);
            sb.append("'");
        }
        Boolean standalone = standalone();
        if (standalone != null) {
            sb.append(" standalone='");
            sb.append(standalone);
            sb.append("'");
        }
        sb.append(" ?>");
        return sb.toString();
    }
}
