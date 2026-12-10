package com.reandroid.xml;

import com.reandroid.utils.p014io.FileUtil;
import com.reandroid.xml.kxml2.KXmlSerializer;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.Reader;
import java.io.StringReader;
import java.io.Writer;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class XMLFactory {
    public static XmlPullParser newPullParser(String str) throws XmlPullParserException {
        XmlPullParser newPullParser = newPullParser();
        newPullParser.setInput(new StringReader(str));
        XMLUtil.setLocation(newPullParser, "<XML_STRING>");
        return newPullParser;
    }

    public static XmlPullParser newPullParser(File file) throws XmlPullParserException {
        XmlPullParser newPullParser = newPullParser();
        try {
            newPullParser.setInput(FileUtil.inputStream(file), null);
            XMLUtil.setLocation(newPullParser, file);
            return newPullParser;
        } catch (IOException e) {
            throw new XmlPullParserException(e.getMessage());
        }
    }

    public static XmlPullParser newPullParser(Reader reader) throws XmlPullParserException {
        XmlPullParser newPullParser = newPullParser();
        newPullParser.setInput(reader);
        return newPullParser;
    }

    public static XmlPullParser newPullParser(InputStream inputStream) throws XmlPullParserException {
        XmlPullParser newPullParser = newPullParser();
        newPullParser.setInput(inputStream, null);
        return newPullParser;
    }

    public static XmlPullParser newPullParser() {
        CloseableParser closeableParser = new CloseableParser();
        try {
            closeableParser.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, true);
        } catch (Throwable unused) {
        }
        return closeableParser;
    }

    public static XmlSerializer newSerializer(Writer writer) throws IOException {
        XmlSerializer newSerializer = newSerializer();
        newSerializer.setOutput(writer);
        return newSerializer;
    }

    public static XmlSerializer newSerializer(File file) throws IOException {
        return newSerializer(FileUtil.outputStream(file));
    }

    public static XmlSerializer newSerializer(File file, String str) throws IOException {
        return newSerializer(FileUtil.outputStream(file), str);
    }

    public static XmlSerializer newSerializer(OutputStream outputStream) throws IOException {
        XmlSerializer newSerializer = newSerializer();
        newSerializer.setOutput(outputStream, "utf-8");
        return newSerializer;
    }

    public static XmlSerializer newSerializer(OutputStream outputStream, String str) throws IOException {
        XmlSerializer newSerializer = newSerializer();
        if (str == null) {
            str = "utf-8";
        }
        newSerializer.setOutput(outputStream, str);
        return newSerializer;
    }

    public static XmlSerializer newSerializer() {
        return new CloseableSerializer();
    }

    public static void setEnableIndentAttributes(XmlSerializer xmlSerializer, boolean z) {
        KXmlSerializer kXmlSerializer = getKXmlSerializer(xmlSerializer);
        if (kXmlSerializer != null) {
            kXmlSerializer.setEnableIndentAttributes(z);
        }
    }

    private static KXmlSerializer getKXmlSerializer(XmlSerializer xmlSerializer) {
        if (xmlSerializer instanceof KXmlSerializer) {
            return (KXmlSerializer) xmlSerializer;
        }
        while (xmlSerializer instanceof XmlSerializerWrapper) {
            xmlSerializer = ((XmlSerializerWrapper) xmlSerializer).getBaseSerializer();
            if (xmlSerializer instanceof KXmlSerializer) {
                return (KXmlSerializer) xmlSerializer;
            }
        }
        return null;
    }
}
