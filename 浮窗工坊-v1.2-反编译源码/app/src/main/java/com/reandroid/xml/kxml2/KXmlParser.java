package com.reandroid.xml.kxml2;

import androidx.core.os.EnvironmentCompat;
import androidx.core.view.InputDeviceCompat;
import com.reandroid.apkeditor.Options;
import com.reandroid.dex.sections.Marker;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.HashMap;
import java.util.Map;
import kotlin.text.Typography;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;

/* loaded from: classes2.dex */
public class KXmlParser implements XmlPullParser, Closeable {
    private static final char[] ANY;
    private static final int ATTLISTDECL = 13;
    private static final char[] COMMENT_DOUBLE_DASH;
    private static final Map<String, String> DEFAULT_ENTITIES;
    private static final char[] DOUBLE_QUOTE;
    private static final int ELEMENTDECL = 11;
    private static final char[] EMPTY;
    private static final char[] END_CDATA;
    private static final char[] END_COMMENT;
    private static final char[] END_PROCESSING_INSTRUCTION;
    private static final int ENTITYDECL = 12;
    private static final String FEATURE_RELAXED = "http://xmlpull.org/v1/doc/features.html#relaxed";
    private static final char[] FIXED;
    private static final String ILLEGAL_TYPE = "Wrong event type";
    private static final char[] IMPLIED;
    private static final char[] NDATA;
    private static final char[] NOTATION;
    private static final int NOTATIONDECL = 14;
    private static final int PARAMETER_ENTITY_REF = 15;
    private static final String PROPERTY_LOCATION = "http://xmlpull.org/v1/doc/properties.html#location";
    private static final String PROPERTY_XMLDECL_STANDALONE = "http://xmlpull.org/v1/doc/properties.html#xmldecl-standalone";
    private static final String PROPERTY_XMLDECL_VERSION = "http://xmlpull.org/v1/doc/properties.html#xmldecl-version";
    private static final char[] PUBLIC;
    private static final char[] REQUIRED;
    private static final char[] SINGLE_QUOTE;
    private static final char[] START_ATTLIST;
    private static final char[] START_CDATA;
    private static final char[] START_COMMENT;
    private static final char[] START_DOCTYPE;
    private static final char[] START_ELEMENT;
    private static final char[] START_ENTITY;
    private static final char[] START_NOTATION;
    private static final char[] START_PROCESSING_INSTRUCTION;
    private static final char[] SYSTEM;
    private static final String UNEXPECTED_EOF = "Unexpected EOF";
    private static final int XML_DECLARATION = 998;
    private int attributeCount;
    private StringBuilder bufferCapture;
    private int bufferStartColumn;
    private int bufferStartLine;
    private Map<String, Map<String, String>> defaultAttributes;
    private boolean degenerated;
    private int depth;
    private Map<String, char[]> documentEntities;
    private String encoding;
    private String error;
    private boolean isWhitespace;
    private boolean keepNamespaceAttributes;
    private Object location;
    private boolean mClosedWithTag;
    private String name;
    private String namespace;
    private ContentSource nextContentSource;
    private boolean parsedTopLevelStartTag;
    private String prefix;
    private boolean processDocDecl;
    private boolean processNsp;
    private String publicId;
    private Reader reader;
    private boolean relaxed;
    private String rootElementName;
    private Boolean standalone;
    private String systemId;
    private String text;
    private int type;
    private boolean unresolved;
    private String version;
    private String[] elementStack = new String[16];
    private String[] nspStack = new String[8];
    private int[] nspCounts = new int[4];
    private char[] buffer = new char[8192];
    private int position = 0;
    private int limit = 0;
    private String[] attributes = new String[16];

    enum ValueContext {
        ATTRIBUTE,
        TEXT,
        ENTITY_DECLARATION
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public boolean isAttributeDefault(int i) {
        return false;
    }

    static {
        HashMap hashMap = new HashMap();
        DEFAULT_ENTITIES = hashMap;
        hashMap.put("lt", "<");
        hashMap.put("gt", ">");
        hashMap.put("amp", "&");
        hashMap.put("apos", "'");
        hashMap.put("quot", "\"");
        START_COMMENT = new char[]{Typography.less, '!', '-', '-'};
        END_COMMENT = new char[]{'-', '-', Typography.greater};
        COMMENT_DOUBLE_DASH = new char[]{'-', '-'};
        START_CDATA = new char[]{Typography.less, '!', '[', 'C', 'D', 'A', 'T', 'A', '['};
        END_CDATA = new char[]{']', ']', Typography.greater};
        START_PROCESSING_INSTRUCTION = new char[]{Typography.less, '?'};
        END_PROCESSING_INSTRUCTION = new char[]{'?', Typography.greater};
        START_DOCTYPE = new char[]{Typography.less, '!', 'D', 'O', 'C', 'T', 'Y', 'P', 'E'};
        SYSTEM = new char[]{'S', 'Y', 'S', 'T', 'E', 'M'};
        PUBLIC = new char[]{'P', 'U', 'B', 'L', 'I', 'C'};
        START_ELEMENT = new char[]{Typography.less, '!', 'E', 'L', 'E', 'M', 'E', 'N', 'T'};
        START_ATTLIST = new char[]{Typography.less, '!', 'A', 'T', 'T', 'L', 'I', 'S', 'T'};
        START_ENTITY = new char[]{Typography.less, '!', 'E', 'N', 'T', 'I', 'T', 'Y'};
        START_NOTATION = new char[]{Typography.less, '!', 'N', 'O', 'T', 'A', 'T', 'I', 'O', 'N'};
        EMPTY = new char[]{'E', 'M', 'P', 'T', 'Y'};
        ANY = new char[]{'A', 'N', 'Y'};
        NDATA = new char[]{'N', 'D', 'A', 'T', 'A'};
        NOTATION = new char[]{'N', 'O', 'T', 'A', 'T', 'I', 'O', 'N'};
        REQUIRED = new char[]{'R', 'E', 'Q', 'U', 'I', 'R', 'E', 'D'};
        IMPLIED = new char[]{'I', 'M', 'P', 'L', 'I', 'E', 'D'};
        FIXED = new char[]{'F', 'I', 'X', 'E', 'D'};
        SINGLE_QUOTE = new char[]{'\''};
        DOUBLE_QUOTE = new char[]{Typography.quote};
    }

    public void keepNamespaceAttributes() {
        this.keepNamespaceAttributes = true;
    }

    public boolean isClosedWithTag() {
        return this.mClosedWithTag;
    }

    private boolean adjustNsp() throws XmlPullParserException {
        int i;
        int i2 = 0;
        boolean z = false;
        while (true) {
            i = this.attributeCount;
            String str = null;
            if (i2 >= (i << 2)) {
                break;
            }
            String str2 = this.attributes[i2 + 2];
            int indexOf = str2.indexOf(58);
            if (indexOf != -1) {
                String substring = str2.substring(0, indexOf);
                str = str2.substring(indexOf + 1);
                str2 = substring;
            } else if (!str2.equals("xmlns")) {
                i2 += 4;
            }
            if (str2.equals("xmlns")) {
                int[] iArr = this.nspCounts;
                int i3 = this.depth;
                int i4 = iArr[i3];
                iArr[i3] = i4 + 1;
                int i5 = i4 << 1;
                String[] ensureCapacity = ensureCapacity(this.nspStack, i5 + 2);
                this.nspStack = ensureCapacity;
                ensureCapacity[i5] = str;
                String[] strArr = this.attributes;
                int i6 = i2 + 3;
                ensureCapacity[i5 + 1] = strArr[i6];
                if (str != null && strArr[i6].isEmpty()) {
                    checkRelaxed("illegal empty namespace");
                }
                boolean z2 = this.keepNamespaceAttributes;
                String[] strArr2 = this.attributes;
                if (z2) {
                    strArr2[i2] = "http://www.w3.org/2000/xmlns/";
                } else {
                    int i7 = this.attributeCount - 1;
                    this.attributeCount = i7;
                    System.arraycopy(strArr2, i2 + 4, strArr2, i2, (i7 << 2) - i2);
                    i2 -= 4;
                    i2 += 4;
                }
            }
            z = true;
            i2 += 4;
        }
        if (z) {
            for (int i8 = (i << 2) - 4; i8 >= 0; i8 -= 4) {
                int i9 = i8 + 2;
                String str3 = this.attributes[i9];
                int indexOf2 = str3.indexOf(58);
                if (indexOf2 == 0 && !this.relaxed) {
                    throw new XmlPullParserException("illegal attribute name: " + str3, this, null);
                }
                if (indexOf2 != -1) {
                    String substring2 = str3.substring(0, indexOf2);
                    String substring3 = str3.substring(indexOf2 + 1);
                    String namespace = getNamespace(substring2);
                    if (namespace == null && !this.relaxed) {
                        throw new XmlPullParserException("Undefined Prefix: " + substring2, this, null);
                    }
                    String[] strArr3 = this.attributes;
                    strArr3[i8] = namespace;
                    strArr3[i8 + 1] = substring2;
                    strArr3[i9] = substring3;
                }
            }
        }
        int indexOf3 = this.name.indexOf(58);
        if (indexOf3 == 0) {
            checkRelaxed("illegal tag name: " + this.name);
        }
        if (indexOf3 != -1) {
            this.prefix = this.name.substring(0, indexOf3);
            this.name = this.name.substring(indexOf3 + 1);
        }
        String namespace2 = getNamespace(this.prefix);
        this.namespace = namespace2;
        if (namespace2 == null) {
            if (this.prefix != null) {
                checkRelaxed("undefined prefix: " + this.prefix);
            }
            this.namespace = "";
        }
        return z;
    }

    private String[] ensureCapacity(String[] strArr, int i) {
        if (strArr.length >= i) {
            return strArr;
        }
        String[] strArr2 = new String[i + 16];
        System.arraycopy(strArr, 0, strArr2, 0, strArr.length);
        return strArr2;
    }

    private void checkRelaxed(String str) throws XmlPullParserException {
        if (!this.relaxed) {
            throw new XmlPullParserException(str, this, null);
        }
        if (this.error == null) {
            this.error = "Error: " + str;
        }
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int next() throws XmlPullParserException, IOException {
        return next(false);
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int nextToken() throws XmlPullParserException, IOException {
        return next(true);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00cc, code lost:
    
        throw new org.xmlpull.p020v1.XmlPullParserException("Unexpected token", r9, null);
     */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00bd  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00d2  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00d1 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private int next(boolean z) throws IOException, XmlPullParserException {
        int i;
        if (this.reader == null) {
            throw new XmlPullParserException("setInput() must be called first.", this, null);
        }
        if (this.type == 3) {
            this.depth--;
        }
        if (this.degenerated) {
            this.degenerated = false;
            this.type = 3;
            return 3;
        }
        String str = this.error;
        if (str != null) {
            if (z) {
                this.text = str;
                this.type = 9;
                this.error = null;
                return 9;
            }
            this.error = null;
        }
        int peekType = peekType(false);
        this.type = peekType;
        if (peekType == XML_DECLARATION) {
            readXmlDeclaration();
            this.type = peekType(false);
        }
        this.text = null;
        this.isWhitespace = true;
        this.prefix = null;
        this.name = null;
        this.namespace = null;
        this.attributeCount = -1;
        boolean z2 = !z;
        while (true) {
            int i2 = this.type;
            switch (i2) {
                case 1:
                    return i2;
                case 2:
                    parseStartTag(false, z2);
                    return this.type;
                case 3:
                    readEndTag();
                    return this.type;
                case 4:
                    this.text = readValue(Typography.less, !z, z2, ValueContext.TEXT);
                    if (this.depth == 0 && this.isWhitespace) {
                        this.type = 7;
                    }
                    if (this.depth == 0 || ((i = this.type) != 6 && i != 4 && i != 5)) {
                        int i3 = this.type;
                        if (z) {
                            return i3;
                        }
                        if (i3 == 7) {
                            this.text = null;
                        }
                        int peekType2 = peekType(false);
                        String str2 = this.text;
                        if (str2 != null && !str2.isEmpty() && peekType2 < 4) {
                            this.type = 4;
                            return 4;
                        }
                        this.type = peekType2;
                    }
                    break;
                case 5:
                    read(START_CDATA);
                    this.text = readUntil(END_CDATA, true);
                    if (this.depth == 0) {
                        break;
                    }
                    int i32 = this.type;
                    if (z) {
                    }
                    break;
                case 6:
                    if (z) {
                        StringBuilder sb = new StringBuilder();
                        readEntity(sb, true, z2, ValueContext.TEXT);
                        this.text = sb.toString();
                        if (this.depth == 0) {
                        }
                        int i322 = this.type;
                        if (z) {
                        }
                    }
                    this.text = readValue(Typography.less, !z, z2, ValueContext.TEXT);
                    if (this.depth == 0) {
                        this.type = 7;
                        break;
                    }
                    if (this.depth == 0) {
                    }
                    int i3222 = this.type;
                    if (z) {
                    }
                    break;
                case 7:
                default:
                    throw new XmlPullParserException("Unexpected token", this, null);
                case 8:
                    read(START_PROCESSING_INSTRUCTION);
                    String readUntil = readUntil(END_PROCESSING_INSTRUCTION, z);
                    if (z) {
                        this.text = readUntil;
                    }
                    if (this.depth == 0) {
                    }
                    int i32222 = this.type;
                    if (z) {
                    }
                    break;
                case 9:
                    String readComment = readComment(z);
                    if (z) {
                        this.text = readComment;
                    }
                    if (this.depth == 0) {
                    }
                    int i322222 = this.type;
                    if (z) {
                    }
                    break;
                case 10:
                    readDoctype(z);
                    if (this.parsedTopLevelStartTag) {
                        throw new XmlPullParserException("Unexpected token", this, null);
                    }
                    if (this.depth == 0) {
                    }
                    int i3222222 = this.type;
                    if (z) {
                    }
                    break;
            }
        }
    }

    private String readUntil(char[] cArr, boolean z) throws IOException, XmlPullParserException {
        StringBuilder sb;
        int i;
        int i2 = this.position;
        if (!z || this.text == null) {
            sb = null;
        } else {
            sb = new StringBuilder();
            sb.append(this.text);
        }
        while (true) {
            int i3 = this.position;
            if (cArr.length + i3 > this.limit) {
                if (i2 < i3 && z) {
                    if (sb == null) {
                        sb = new StringBuilder();
                    }
                    sb.append(this.buffer, i2, this.position - i2);
                }
                if (!fillBuffer(cArr.length)) {
                    checkRelaxed(UNEXPECTED_EOF);
                    this.type = 9;
                    return null;
                }
                i2 = this.position;
            }
            for (int i4 = 0; i4 < cArr.length; i4++) {
                char[] cArr2 = this.buffer;
                i = this.position;
                if (cArr2[i + i4] != cArr[i4]) {
                    break;
                }
            }
            int i5 = this.position;
            this.position = cArr.length + i5;
            if (!z) {
                return null;
            }
            char[] cArr3 = this.buffer;
            if (sb == null) {
                return new String(cArr3, i2, i5 - i2);
            }
            sb.append(cArr3, i2, i5 - i2);
            return sb.toString();
            this.position = i + 1;
        }
    }

    private void readXmlDeclaration() throws IOException, XmlPullParserException {
        if (this.bufferStartLine != 0 || this.bufferStartColumn != 0 || this.position != 0) {
            checkRelaxed("processing instructions must not start with xml");
        }
        read(START_PROCESSING_INSTRUCTION);
        parseStartTag(true, true);
        int i = 2;
        if (this.attributeCount < 1 || !Marker.VERSION.equals(this.attributes[2])) {
            checkRelaxed("version expected");
        }
        String[] strArr = this.attributes;
        this.version = strArr[3];
        if (1 >= this.attributeCount || !"encoding".equals(strArr[6])) {
            i = 1;
        } else {
            this.encoding = this.attributes[7];
        }
        if (i < this.attributeCount) {
            int i2 = i << 2;
            if ("standalone".equals(this.attributes[i2 + 2])) {
                String str = this.attributes[i2 + 3];
                if ("yes".equals(str)) {
                    this.standalone = Boolean.TRUE;
                } else if ("no".equals(str)) {
                    this.standalone = Boolean.FALSE;
                } else {
                    checkRelaxed("illegal standalone value: " + str);
                }
                i++;
            }
        }
        if (i != this.attributeCount) {
            checkRelaxed("unexpected attributes in XML declaration");
        }
        this.isWhitespace = true;
        this.text = null;
    }

    private String readComment(boolean z) throws IOException, XmlPullParserException {
        read(START_COMMENT);
        if (this.relaxed) {
            return readUntil(END_COMMENT, z);
        }
        String readUntil = readUntil(COMMENT_DOUBLE_DASH, z);
        if (peekCharacter() != 62) {
            throw new XmlPullParserException("Comments may not contain --", this, null);
        }
        this.position++;
        return readUntil;
    }

    private void readDoctype(boolean z) throws IOException, XmlPullParserException {
        int i;
        read(START_DOCTYPE);
        if (z) {
            this.bufferCapture = new StringBuilder();
            i = this.position;
        } else {
            i = -1;
        }
        try {
            skip();
            this.rootElementName = readName();
            readExternalId(true, true);
            skip();
            if (peekCharacter() == 91) {
                readInternalSubset();
            }
            skip();
            read(Typography.greater);
        } finally {
            if (z) {
                this.bufferCapture.append(this.buffer, 0, this.position);
                this.bufferCapture.delete(0, i);
                this.text = this.bufferCapture.toString();
                this.bufferCapture = null;
            }
        }
    }

    private boolean readExternalId(boolean z, boolean z2) throws IOException, XmlPullParserException {
        int peekCharacter;
        skip();
        int peekCharacter2 = peekCharacter();
        if (peekCharacter2 == 83) {
            read(SYSTEM);
        } else {
            if (peekCharacter2 != 80) {
                return false;
            }
            read(PUBLIC);
            skip();
            if (z2) {
                this.publicId = readQuotedId(true);
            } else {
                readQuotedId(false);
            }
        }
        skip();
        if (!z && (peekCharacter = peekCharacter()) != 34 && peekCharacter != 39) {
            return true;
        }
        if (z2) {
            this.systemId = readQuotedId(true);
        } else {
            readQuotedId(false);
        }
        return true;
    }

    private String readQuotedId(boolean z) throws IOException, XmlPullParserException {
        char[] cArr;
        int peekCharacter = peekCharacter();
        if (peekCharacter == 34) {
            cArr = DOUBLE_QUOTE;
        } else if (peekCharacter == 39) {
            cArr = SINGLE_QUOTE;
        } else {
            throw new XmlPullParserException("Expected a quoted string", this, null);
        }
        this.position++;
        return readUntil(cArr, z);
    }

    private void readInternalSubset() throws IOException, XmlPullParserException {
        read('[');
        while (true) {
            skip();
            if (peekCharacter() == 93) {
                this.position++;
                return;
            }
            switch (peekType(true)) {
                case 8:
                    read(START_PROCESSING_INSTRUCTION);
                    readUntil(END_PROCESSING_INSTRUCTION, false);
                    break;
                case 9:
                    readComment(false);
                    break;
                case 10:
                default:
                    throw new XmlPullParserException("Unexpected token", this, null);
                case 11:
                    readElementDeclaration();
                    break;
                case 12:
                    readEntityDeclaration();
                    break;
                case 13:
                    readAttributeListDeclaration();
                    break;
                case 14:
                    readNotationDeclaration();
                    break;
                case 15:
                    throw new XmlPullParserException("Parameter entity references are not supported", this, null);
            }
        }
    }

    private void readElementDeclaration() throws IOException, XmlPullParserException {
        read(START_ELEMENT);
        skip();
        readName();
        readContentSpec();
        skip();
        read(Typography.greater);
    }

    private void readContentSpec() throws IOException, XmlPullParserException {
        skip();
        int peekCharacter = peekCharacter();
        int i = 0;
        if (peekCharacter != 40) {
            char[] cArr = EMPTY;
            if (peekCharacter == cArr[0]) {
                read(cArr);
                return;
            }
            char[] cArr2 = ANY;
            if (peekCharacter == cArr2[0]) {
                read(cArr2);
                return;
            }
            throw new XmlPullParserException("Expected element content spec", this, null);
        }
        do {
            if (peekCharacter == 40) {
                i++;
            } else if (peekCharacter == 41) {
                i--;
            } else if (peekCharacter == -1) {
                throw new XmlPullParserException("Unterminated element content spec", this, null);
            }
            this.position++;
            peekCharacter = peekCharacter();
        } while (i > 0);
        if (peekCharacter == 42 || peekCharacter == 63 || peekCharacter == 43) {
            this.position++;
        }
    }

    private void readAttributeListDeclaration() throws IOException, XmlPullParserException {
        read(START_ATTLIST);
        skip();
        String readName = readName();
        while (true) {
            skip();
            if (peekCharacter() == 62) {
                this.position++;
                return;
            }
            String readName2 = readName();
            skip();
            if (this.position + 1 >= this.limit && !fillBuffer(2)) {
                throw new XmlPullParserException("Malformed attribute list", this, null);
            }
            char[] cArr = this.buffer;
            int i = this.position;
            char c = cArr[i];
            char[] cArr2 = NOTATION;
            if (c == cArr2[0] && cArr[i + 1] == cArr2[1]) {
                read(cArr2);
                skip();
            }
            if (peekCharacter() == 40) {
                this.position++;
                while (true) {
                    skip();
                    readName();
                    skip();
                    int peekCharacter = peekCharacter();
                    if (peekCharacter == 41) {
                        this.position++;
                        break;
                    } else if (peekCharacter == 124) {
                        this.position++;
                    } else {
                        throw new XmlPullParserException("Malformed attribute type", this, null);
                    }
                }
            } else {
                readName();
            }
            skip();
            int peekCharacter2 = peekCharacter();
            if (peekCharacter2 == 35) {
                this.position++;
                int peekCharacter3 = peekCharacter();
                if (peekCharacter3 == 82) {
                    read(REQUIRED);
                } else if (peekCharacter3 == 73) {
                    read(IMPLIED);
                } else if (peekCharacter3 == 70) {
                    read(FIXED);
                } else {
                    throw new XmlPullParserException("Malformed attribute type", this, null);
                }
                skip();
                peekCharacter2 = peekCharacter();
            }
            if (peekCharacter2 == 34 || peekCharacter2 == 39) {
                this.position++;
                String readValue = readValue((char) peekCharacter2, true, true, ValueContext.ATTRIBUTE);
                if (peekCharacter() == peekCharacter2) {
                    this.position++;
                }
                defineAttributeDefault(readName, readName2, readValue);
            }
        }
    }

    private void defineAttributeDefault(String str, String str2, String str3) {
        if (this.defaultAttributes == null) {
            this.defaultAttributes = new HashMap();
        }
        Map<String, String> map = this.defaultAttributes.get(str);
        if (map == null) {
            map = new HashMap<>();
            this.defaultAttributes.put(str, map);
        }
        map.put(str2, str3);
    }

    private void readEntityDeclaration() throws IOException, XmlPullParserException {
        boolean z;
        String readValue;
        read(START_ENTITY);
        skip();
        if (peekCharacter() == 37) {
            this.position++;
            skip();
            z = false;
        } else {
            z = true;
        }
        String readName = readName();
        skip();
        int peekCharacter = peekCharacter();
        if (peekCharacter == 34 || peekCharacter == 39) {
            this.position++;
            readValue = readValue((char) peekCharacter, true, false, ValueContext.ENTITY_DECLARATION);
            if (peekCharacter() == peekCharacter) {
                this.position++;
            }
        } else if (readExternalId(true, false)) {
            skip();
            int peekCharacter2 = peekCharacter();
            char[] cArr = NDATA;
            if (peekCharacter2 == cArr[0]) {
                read(cArr);
                skip();
                readName();
            }
            readValue = "";
        } else {
            throw new XmlPullParserException("Expected entity value or external ID", this, null);
        }
        if (z && this.processDocDecl) {
            if (this.documentEntities == null) {
                this.documentEntities = new HashMap();
            }
            this.documentEntities.put(readName, readValue.toCharArray());
        }
        skip();
        read(Typography.greater);
    }

    private void readNotationDeclaration() throws IOException, XmlPullParserException {
        read(START_NOTATION);
        skip();
        readName();
        if (!readExternalId(false, false)) {
            throw new XmlPullParserException("Expected external ID or public ID for notation", this, null);
        }
        skip();
        read(Typography.greater);
    }

    private void readEndTag() throws IOException, XmlPullParserException {
        read(Typography.less);
        read('/');
        this.name = readName();
        skip();
        read(Typography.greater);
        int i = this.depth;
        int i2 = (i - 1) << 2;
        String str = this.name;
        if (i == 0) {
            checkRelaxed("read end tag " + str + " with no tags open");
            this.type = 9;
            return;
        }
        int i3 = i2 + 3;
        if (str.equals(this.elementStack[i3])) {
            String[] strArr = this.elementStack;
            this.namespace = strArr[i2];
            this.prefix = strArr[i2 + 1];
            this.name = strArr[i2 + 2];
            return;
        }
        if (!this.relaxed) {
            throw new XmlPullParserException("expected: /" + this.elementStack[i3] + " read: " + this.name, this, null);
        }
    }

    private int peekType(boolean z) throws IOException, XmlPullParserException {
        this.mClosedWithTag = false;
        if (this.position >= this.limit && !fillBuffer(1)) {
            return 1;
        }
        char[] cArr = this.buffer;
        int i = this.position;
        char c = cArr[i];
        if (c == '%') {
            return z ? 15 : 4;
        }
        if (c == '&') {
            return 6;
        }
        if (c != '<') {
            return 4;
        }
        if (i + 3 >= this.limit && !fillBuffer(4)) {
            throw new XmlPullParserException("Dangling <", this, null);
        }
        char[] cArr2 = this.buffer;
        int i2 = this.position;
        char c2 = cArr2[i2 + 1];
        if (c2 == '!') {
            char c3 = cArr2[i2 + 2];
            if (c3 == '-') {
                return 9;
            }
            if (c3 == 'A') {
                return 13;
            }
            if (c3 == 'N') {
                return 14;
            }
            if (c3 == '[') {
                return 5;
            }
            if (c3 == 'D') {
                return 10;
            }
            if (c3 == 'E') {
                char c4 = cArr2[i2 + 3];
                if (c4 == 'L') {
                    return 11;
                }
                if (c4 == 'N') {
                    return 12;
                }
            }
            throw new XmlPullParserException("Unexpected <!", this, null);
        }
        if (c2 == '/') {
            this.mClosedWithTag = true;
            return 3;
        }
        if (c2 != '?') {
            return 2;
        }
        if (i2 + 5 >= this.limit && !fillBuffer(6)) {
            return 8;
        }
        char[] cArr3 = this.buffer;
        int i3 = this.position;
        if (cArr3[i3 + 2] != 'x' && cArr3[i3 + 2] != 'X') {
            return 8;
        }
        if (cArr3[i3 + 3] != 'm' && cArr3[i3 + 3] != 'M') {
            return 8;
        }
        if ((cArr3[i3 + 4] == 'l' || cArr3[i3 + 4] == 'L') && cArr3[i3 + 5] == ' ') {
            return XML_DECLARATION;
        }
        return 8;
    }

    /* JADX WARN: Code restructure failed: missing block: B:72:0x0053, code lost:
    
        r10 = r9.depth;
        r11 = r10 + 1;
        r9.depth = r11;
        r10 = r10 << 2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x005b, code lost:
    
        if (r11 != 1) goto L25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x005d, code lost:
    
        r9.parsedTopLevelStartTag = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x005f, code lost:
    
        r11 = ensureCapacity(r9.elementStack, r10 + 4);
        r9.elementStack = r11;
        r11[r10 + 3] = r9.name;
        r11 = r9.depth;
        r1 = r9.nspCounts;
     */
    /* JADX WARN: Code restructure failed: missing block: B:76:0x0074, code lost:
    
        if (r11 < r1.length) goto L28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x0076, code lost:
    
        r11 = new int[r11 + 4];
        java.lang.System.arraycopy(r1, 0, r11, 0, r1.length);
        r9.nspCounts = r11;
        r1 = r11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:78:0x0081, code lost:
    
        r11 = r9.depth;
        r1[r11] = r1[r11 - 1];
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x008b, code lost:
    
        if (r9.processNsp == false) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:80:0x008d, code lost:
    
        adjustNsp();
     */
    /* JADX WARN: Code restructure failed: missing block: B:81:0x0093, code lost:
    
        r11 = r9.defaultAttributes;
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x0095, code lost:
    
        if (r11 == null) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:83:0x0097, code lost:
    
        r11 = r11.get(r9.name);
     */
    /* JADX WARN: Code restructure failed: missing block: B:84:0x009f, code lost:
    
        if (r11 == null) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:85:0x00a1, code lost:
    
        r11 = r11.entrySet().iterator();
     */
    /* JADX WARN: Code restructure failed: missing block: B:87:0x00ad, code lost:
    
        if (r11.hasNext() == false) goto L96;
     */
    /* JADX WARN: Code restructure failed: missing block: B:88:0x00af, code lost:
    
        r0 = r11.next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:89:0x00bf, code lost:
    
        if (getAttributeValue(null, r0.getKey()) != null) goto L99;
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x00c1, code lost:
    
        r1 = r9.attributeCount;
        r9.attributeCount = r1 + 1;
        r1 = r1 << 2;
        r2 = ensureCapacity(r9.attributes, r1 + 4);
        r9.attributes = r2;
        r2[r1] = "";
        r2[r1 + 1] = null;
        r2[r1 + 2] = r0.getKey();
        r9.attributes[r1 + 3] = r0.getValue();
     */
    /* JADX WARN: Code restructure failed: missing block: B:96:0x00f0, code lost:
    
        r11 = r9.elementStack;
        r11[r10] = r9.namespace;
        r11[r10 + 1] = r9.prefix;
        r11[r10 + 2] = r9.name;
     */
    /* JADX WARN: Code restructure failed: missing block: B:97:0x0102, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:98:0x0091, code lost:
    
        r9.namespace = "";
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void parseStartTag(boolean z, boolean z2) throws IOException, XmlPullParserException {
        if (!z) {
            read(Typography.less);
        }
        this.name = readName();
        this.attributeCount = 0;
        while (true) {
            skip();
            if (this.position >= this.limit && !fillBuffer(1)) {
                checkRelaxed(UNEXPECTED_EOF);
                return;
            }
            char[] cArr = this.buffer;
            int i = this.position;
            char c = cArr[i];
            if (!z) {
                if (c != '/') {
                    if (c == '>') {
                        this.position = i + 1;
                        break;
                    }
                } else {
                    this.degenerated = true;
                    this.position = i + 1;
                    skip();
                    read(Typography.greater);
                    break;
                }
            } else if (c == '?') {
                this.position = i + 1;
                read(Typography.greater);
                return;
            }
            String readName = readName();
            int i2 = this.attributeCount;
            this.attributeCount = i2 + 1;
            int i3 = i2 << 2;
            String[] ensureCapacity = ensureCapacity(this.attributes, i3 + 4);
            this.attributes = ensureCapacity;
            ensureCapacity[i3] = "";
            ensureCapacity[i3 + 1] = null;
            ensureCapacity[i3 + 2] = readName;
            skip();
            if (this.position >= this.limit && !fillBuffer(1)) {
                checkRelaxed(UNEXPECTED_EOF);
                return;
            }
            char[] cArr2 = this.buffer;
            int i4 = this.position;
            if (cArr2[i4] == '=') {
                this.position = i4 + 1;
                skip();
                if (this.position >= this.limit && !fillBuffer(1)) {
                    checkRelaxed(UNEXPECTED_EOF);
                    return;
                }
                char[] cArr3 = this.buffer;
                int i5 = this.position;
                char c2 = cArr3[i5];
                if (c2 == '\'' || c2 == '\"') {
                    this.position = i5 + 1;
                } else {
                    if (!this.relaxed) {
                        throw new XmlPullParserException("attr value delimiter missing!", this, null);
                    }
                    c2 = ' ';
                }
                this.attributes[i3 + 3] = readValue(c2, true, z2, ValueContext.ATTRIBUTE);
                if (c2 != ' ' && peekCharacter() == c2) {
                    this.position++;
                }
            } else if (this.relaxed) {
                this.attributes[i3 + 3] = readName;
            } else {
                checkRelaxed("Attr.value missing f. " + readName);
                this.attributes[i3 + 3] = readName;
            }
        }
    }

    private void readEntity(StringBuilder sb, boolean z, boolean z2, ValueContext valueContext) throws IOException, XmlPullParserException {
        int parseInt;
        char[] cArr;
        int length = sb.length();
        char[] cArr2 = this.buffer;
        int i = this.position;
        this.position = i + 1;
        if (cArr2[i] != '&') {
            throw new AssertionError();
        }
        sb.append(Typography.amp);
        while (true) {
            int peekCharacter = peekCharacter();
            if (peekCharacter == 59) {
                sb.append(';');
                this.position++;
                String substring = sb.substring(length + 1, sb.length() - 1);
                if (z) {
                    this.name = substring;
                }
                if (substring.startsWith("#")) {
                    try {
                        if (substring.startsWith("#x")) {
                            parseInt = Integer.parseInt(substring.substring(2), 16);
                        } else {
                            parseInt = Integer.parseInt(substring.substring(1));
                        }
                        sb.delete(length, sb.length());
                        sb.appendCodePoint(parseInt);
                        this.unresolved = false;
                        return;
                    } catch (NumberFormatException unused) {
                        throw new XmlPullParserException("Invalid character reference: &" + substring);
                    } catch (IllegalArgumentException unused2) {
                        throw new XmlPullParserException("Invalid character reference: &" + substring);
                    }
                }
                if (valueContext != ValueContext.ENTITY_DECLARATION) {
                    String str = DEFAULT_ENTITIES.get(substring);
                    if (str != null) {
                        sb.delete(length, sb.length());
                        this.unresolved = false;
                        sb.append(str);
                        return;
                    }
                    Map<String, char[]> map = this.documentEntities;
                    if (map != null && (cArr = map.get(substring)) != null) {
                        sb.delete(length, sb.length());
                        this.unresolved = false;
                        if (this.processDocDecl) {
                            pushContentSource(cArr);
                            return;
                        } else {
                            sb.append(cArr);
                            return;
                        }
                    }
                    if (this.systemId != null) {
                        sb.delete(length, sb.length());
                        return;
                    }
                    this.unresolved = true;
                    if (z2) {
                        checkRelaxed("unresolved: &" + substring + ";");
                        return;
                    }
                    return;
                }
                return;
            }
            if (peekCharacter >= 128 || ((peekCharacter >= 48 && peekCharacter <= 57) || ((peekCharacter >= 97 && peekCharacter <= 122) || ((peekCharacter >= 65 && peekCharacter <= 90) || peekCharacter == 95 || peekCharacter == 45 || peekCharacter == 35)))) {
                this.position++;
                sb.append((char) peekCharacter);
            } else {
                if (!this.relaxed) {
                    throw new XmlPullParserException("unterminated entity ref", this, null);
                }
                return;
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x0137, code lost:
    
        return new java.lang.String(r17.buffer, r3, r17.position - r3);
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0138, code lost:
    
        r4.append(r7, r3, r6 - r3);
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0140, code lost:
    
        return r4.toString();
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x0094, code lost:
    
        r4 = new java.lang.StringBuilder();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private String readValue(char c, boolean z, boolean z2, ValueContext valueContext) throws IOException, XmlPullParserException {
        StringBuilder sb;
        int i = this.position;
        if (valueContext != ValueContext.TEXT || this.text == null) {
            sb = null;
        } else {
            sb = new StringBuilder();
            sb.append(this.text);
        }
        while (true) {
            int i2 = this.position;
            if (i2 >= this.limit) {
                if (i < i2) {
                    if (sb == null) {
                        sb = new StringBuilder();
                    }
                    sb.append(this.buffer, i, this.position - i);
                }
                if (!fillBuffer(1)) {
                    return sb != null ? sb.toString() : "";
                }
                i2 = this.position;
                i = i2;
            }
            char[] cArr = this.buffer;
            char c2 = cArr[i2];
            if (c2 == c || ((c == ' ' && (c2 <= ' ' || c2 == '>')) || (c2 == '&' && !z))) {
                break;
            }
            if (c2 != '\r' && ((c2 != '\n' || valueContext != ValueContext.ATTRIBUTE) && c2 != '&' && c2 != '<' && ((c2 != ']' || valueContext != ValueContext.TEXT) && (c2 != '%' || valueContext != ValueContext.ENTITY_DECLARATION)))) {
                this.isWhitespace &= c2 <= ' ';
                this.position++;
            } else {
                sb.append(this.buffer, i, this.position - i);
                if (c2 == '\r') {
                    if (this.position + 1 < this.limit || fillBuffer(2)) {
                        char[] cArr2 = this.buffer;
                        int i3 = this.position;
                        if (cArr2[i3 + 1] == '\n') {
                            this.position = i3 + 1;
                        }
                    }
                    if (valueContext != ValueContext.ATTRIBUTE) {
                        c2 = '\n';
                        this.position++;
                        sb.append(c2);
                        i = this.position;
                    }
                    c2 = ' ';
                    this.position++;
                    sb.append(c2);
                    i = this.position;
                } else if (c2 == '\n') {
                    c2 = ' ';
                    this.position++;
                    sb.append(c2);
                    i = this.position;
                } else if (c2 == '&') {
                    this.isWhitespace = false;
                    readEntity(sb, false, z2, valueContext);
                    i = this.position;
                } else {
                    if (c2 == '<') {
                        if (valueContext == ValueContext.ATTRIBUTE) {
                            checkRelaxed("Illegal: \"<\" inside attribute value");
                        }
                        this.isWhitespace = false;
                    } else {
                        if (c2 != ']') {
                            if (c2 == '%') {
                                throw new XmlPullParserException("This parser doesn't support parameter entities", this, null);
                            }
                            throw new AssertionError();
                        }
                        if (this.position + 2 < this.limit || fillBuffer(3)) {
                            char[] cArr3 = this.buffer;
                            int i4 = this.position;
                            if (cArr3[i4 + 1] == ']' && cArr3[i4 + 2] == '>') {
                                checkRelaxed("Illegal: \"]]>\" outside CDATA section");
                            }
                        }
                        this.isWhitespace = false;
                    }
                    this.position++;
                    sb.append(c2);
                    i = this.position;
                }
            }
        }
    }

    private void read(char c) throws IOException, XmlPullParserException {
        int peekCharacter = peekCharacter();
        if (peekCharacter != c) {
            checkRelaxed("expected: '" + c + "' actual: '" + ((char) peekCharacter) + "'");
            if (peekCharacter == -1) {
                return;
            }
        }
        this.position++;
    }

    private void read(char[] cArr) throws IOException, XmlPullParserException {
        if (this.position + cArr.length > this.limit && !fillBuffer(cArr.length)) {
            checkRelaxed("expected: '" + new String(cArr) + "' but was EOF");
            return;
        }
        for (int i = 0; i < cArr.length; i++) {
            if (this.buffer[this.position + i] != cArr[i]) {
                checkRelaxed("expected: \"" + new String(cArr) + "\" but was \"" + new String(this.buffer, this.position, cArr.length) + "...\"");
            }
        }
        this.position += cArr.length;
    }

    private int peekCharacter() throws IOException, XmlPullParserException {
        if (this.position < this.limit || fillBuffer(1)) {
            return this.buffer[this.position];
        }
        return -1;
    }

    private boolean fillBuffer(int i) throws IOException, XmlPullParserException {
        int i2;
        int i3;
        while (this.nextContentSource != null) {
            if (this.position < this.limit) {
                throw new XmlPullParserException("Unbalanced entity!", this, null);
            }
            popContentSource();
            if (this.limit - this.position >= i) {
                return true;
            }
        }
        int i4 = 0;
        while (true) {
            i2 = this.position;
            if (i4 >= i2) {
                break;
            }
            if (this.buffer[i4] == '\n') {
                this.bufferStartLine++;
                this.bufferStartColumn = 0;
            } else {
                this.bufferStartColumn++;
            }
            i4++;
        }
        StringBuilder sb = this.bufferCapture;
        if (sb != null) {
            sb.append(this.buffer, 0, i2);
        }
        int i5 = this.limit;
        int i6 = this.position;
        if (i5 != i6) {
            int i7 = i5 - i6;
            this.limit = i7;
            char[] cArr = this.buffer;
            System.arraycopy(cArr, i6, cArr, 0, i7);
        } else {
            this.limit = 0;
        }
        this.position = 0;
        do {
            Reader reader = this.reader;
            char[] cArr2 = this.buffer;
            int i8 = this.limit;
            int read = reader.read(cArr2, i8, cArr2.length - i8);
            if (read == -1) {
                return false;
            }
            i3 = this.limit + read;
            this.limit = i3;
        } while (i3 < i);
        return true;
    }

    private String readName() throws IOException, XmlPullParserException {
        if (this.position >= this.limit && !fillBuffer(1)) {
            checkRelaxed("name expected");
            return "";
        }
        int i = this.position;
        char c = this.buffer[i];
        if ((c >= 'a' && c <= 'z') || ((c >= 'A' && c <= 'Z') || c == '_' || c == ':' || c >= 192 || this.relaxed)) {
            this.position = i + 1;
            StringBuilder sb = null;
            while (true) {
                int i2 = this.position;
                if (i2 >= this.limit) {
                    if (sb == null) {
                        sb = new StringBuilder();
                    }
                    sb.append(this.buffer, i, this.position - i);
                    if (!fillBuffer(1)) {
                        return sb.toString();
                    }
                    i2 = this.position;
                    i = i2;
                }
                char[] cArr = this.buffer;
                char c2 = cArr[i2];
                if ((c2 < 'a' || c2 > 'z') && ((c2 < 'A' || c2 > 'Z') && !((c2 >= '0' && c2 <= '9') || c2 == '_' || c2 == '-' || c2 == ':' || c2 == '.' || c2 >= 183))) {
                    if (sb == null) {
                        return new String(this.buffer, i, this.position - i);
                    }
                    sb.append(cArr, i, i2 - i);
                    return sb.toString();
                }
                this.position = i2 + 1;
            }
        } else {
            checkRelaxed("name expected");
            return "";
        }
    }

    private void skip() throws IOException, XmlPullParserException {
        while (true) {
            if (this.position >= this.limit && !fillBuffer(1)) {
                return;
            }
            char[] cArr = this.buffer;
            int i = this.position;
            if (cArr[i] > ' ') {
                return;
            } else {
                this.position = i + 1;
            }
        }
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public void setInput(Reader reader) throws XmlPullParserException {
        this.reader = reader;
        this.type = 0;
        this.parsedTopLevelStartTag = false;
        this.name = null;
        this.namespace = null;
        this.degenerated = false;
        this.attributeCount = -1;
        this.encoding = null;
        this.version = null;
        this.standalone = null;
        if (reader == null) {
            return;
        }
        this.position = 0;
        this.limit = 0;
        this.bufferStartLine = 0;
        this.bufferStartColumn = 0;
        this.depth = 0;
        this.documentEntities = null;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.xmlpull.p020v1.XmlPullParser
    public void setInput(InputStream inputStream, String str) throws XmlPullParserException {
        int read;
        this.position = 0;
        this.limit = 0;
        boolean z = str == null;
        if (inputStream == null) {
            throw new IllegalArgumentException("is == null");
        }
        if (z) {
            int i = 0;
            while (this.limit < 4 && (read = inputStream.read()) != -1) {
                try {
                    i = (i << 8) | read;
                    char[] cArr = this.buffer;
                    int i2 = this.limit;
                    this.limit = i2 + 1;
                    cArr[i2] = (char) read;
                } catch (Exception e) {
                    throw new XmlPullParserException("Invalid stream or encoding: " + e, this, e);
                }
            }
            if (this.limit == 4) {
                switch (i) {
                    case -131072:
                        this.limit = 0;
                        str = "UTF-32LE";
                        break;
                    case 60:
                        this.buffer[0] = Typography.less;
                        this.limit = 1;
                        str = "UTF-32BE";
                        break;
                    case 65279:
                        this.limit = 0;
                        str = "UTF-32BE";
                        break;
                    case 3932223:
                        char[] cArr2 = this.buffer;
                        cArr2[0] = Typography.less;
                        cArr2[1] = '?';
                        this.limit = 2;
                        str = "UTF-16BE";
                        break;
                    case 1006632960:
                        this.buffer[0] = Typography.less;
                        this.limit = 1;
                        str = "UTF-32LE";
                        break;
                    case 1006649088:
                        char[] cArr3 = this.buffer;
                        cArr3[0] = Typography.less;
                        cArr3[1] = '?';
                        this.limit = 2;
                        str = "UTF-16LE";
                        break;
                    case 1010792557:
                        while (true) {
                            int read2 = inputStream.read();
                            if (read2 == -1) {
                                break;
                            } else {
                                char[] cArr4 = this.buffer;
                                int i3 = this.limit;
                                this.limit = i3 + 1;
                                cArr4[i3] = (char) read2;
                                if (read2 == 62) {
                                    String str2 = new String(this.buffer, 0, this.limit);
                                    int indexOf = str2.indexOf("encoding");
                                    if (indexOf != -1) {
                                        while (str2.charAt(indexOf) != '\"' && str2.charAt(indexOf) != '\'') {
                                            indexOf++;
                                        }
                                        int i4 = indexOf + 1;
                                        str = str2.substring(i4, str2.indexOf(str2.charAt(indexOf), i4));
                                        break;
                                    }
                                }
                            }
                        }
                        break;
                    default:
                        int i5 = (-65536) & i;
                        if (i5 != -16842752) {
                            if (i5 != -131072) {
                                if ((i & InputDeviceCompat.SOURCE_ANY) == -272908544) {
                                    char[] cArr5 = this.buffer;
                                    cArr5[0] = cArr5[3];
                                    this.limit = 1;
                                    str = "UTF-8";
                                    break;
                                }
                            } else {
                                char[] cArr6 = this.buffer;
                                cArr6[0] = (char) ((cArr6[3] << '\b') | cArr6[2]);
                                this.limit = 1;
                                str = "UTF-16LE";
                                break;
                            }
                        } else {
                            char[] cArr7 = this.buffer;
                            cArr7[0] = (char) ((cArr7[2] << '\b') | cArr7[3]);
                            this.limit = 1;
                            str = "UTF-16BE";
                            break;
                        }
                        break;
                }
            }
        }
        String str3 = str != null ? str : "UTF-8";
        int i6 = this.limit;
        setInput(new InputStreamReader(inputStream, str3));
        this.encoding = str3;
        this.limit = i6;
        if (z || peekCharacter() != 65279) {
            return;
        }
        int i7 = this.limit - 1;
        this.limit = i7;
        char[] cArr8 = this.buffer;
        System.arraycopy(cArr8, 1, cArr8, 0, i7);
    }

    public void close() throws IOException {
        Reader reader = this.reader;
        if (reader != null) {
            reader.close();
        }
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public boolean getFeature(String str) {
        if (XmlPullParser.FEATURE_PROCESS_NAMESPACES.equals(str)) {
            return this.processNsp;
        }
        if (FEATURE_RELAXED.equals(str)) {
            return this.relaxed;
        }
        if (XmlPullParser.FEATURE_PROCESS_DOCDECL.equals(str)) {
            return this.processDocDecl;
        }
        return false;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getInputEncoding() {
        return this.encoding;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public void defineEntityReplacementText(String str, String str2) throws XmlPullParserException {
        if (this.processDocDecl) {
            throw new IllegalStateException("Entity replacement text may not be defined with DOCTYPE processing enabled.");
        }
        if (this.reader == null) {
            throw new IllegalStateException("Entity replacement text must be defined after setInput()");
        }
        if (this.documentEntities == null) {
            this.documentEntities = new HashMap();
        }
        this.documentEntities.put(str, str2.toCharArray());
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public Object getProperty(String str) {
        if (str.equals(PROPERTY_XMLDECL_VERSION)) {
            return this.version;
        }
        if (str.equals(PROPERTY_XMLDECL_STANDALONE)) {
            return this.standalone;
        }
        if (str.equals(PROPERTY_LOCATION)) {
            return this.location;
        }
        return null;
    }

    public String getRootElementName() {
        return this.rootElementName;
    }

    public String getSystemId() {
        return this.systemId;
    }

    public String getPublicId() {
        return this.publicId;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int getNamespaceCount(int i) {
        if (i > this.depth) {
            throw new IndexOutOfBoundsException();
        }
        return this.nspCounts[i];
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getNamespacePrefix(int i) {
        return this.nspStack[i << 1];
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getNamespaceUri(int i) {
        return this.nspStack[(i << 1) + 1];
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getNamespace(String str) {
        if (Options.TYPE_XML.equals(str)) {
            return "http://www.w3.org/XML/1998/namespace";
        }
        if ("xmlns".equals(str)) {
            return "http://www.w3.org/2000/xmlns/";
        }
        for (int namespaceCount = (getNamespaceCount(this.depth) << 1) - 2; namespaceCount >= 0; namespaceCount -= 2) {
            String[] strArr = this.nspStack;
            if (str == null) {
                if (strArr[namespaceCount] == null) {
                    return strArr[namespaceCount + 1];
                }
            } else if (str.equals(strArr[namespaceCount])) {
                return this.nspStack[namespaceCount + 1];
            }
        }
        return null;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int getDepth() {
        return this.depth;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getPositionDescription() {
        StringBuilder sb = new StringBuilder();
        Object obj = this.location;
        if (obj != null) {
            sb.append(" at ");
            sb.append(obj);
            sb.append(' ');
        }
        sb.append('[');
        sb.append(getLineNumber());
        sb.append(":");
        sb.append(getColumnNumber());
        sb.append("]\n");
        sb.append(this.type < TYPES.length ? TYPES[this.type] : EnvironmentCompat.MEDIA_UNKNOWN);
        sb.append(' ');
        int i = this.type;
        if (i == 2 || i == 3) {
            if (this.degenerated) {
                sb.append("(empty) ");
            }
            sb.append(Typography.less);
            if (this.type == 3) {
                sb.append('/');
            }
            if (this.prefix != null) {
                sb.append("{").append(this.namespace).append("}").append(this.prefix).append(":");
            }
            sb.append(this.name);
            int i2 = this.attributeCount << 2;
            for (int i3 = 0; i3 < i2; i3 += 4) {
                sb.append(' ');
                int i4 = i3 + 1;
                if (this.attributes[i4] != null) {
                    sb.append("{").append(this.attributes[i3]).append("}").append(this.attributes[i4]).append(":");
                }
                sb.append(this.attributes[i3 + 2]).append("='").append(this.attributes[i3 + 3]).append("'");
            }
            sb.append(Typography.greater);
        } else if (i == 7) {
            sb.append("(whitespace)");
        } else if (i != 4) {
            sb.append(getText());
        } else if (this.isWhitespace) {
            sb.append("(whitespace)");
        } else {
            String text = getText();
            if (text.length() > 16) {
                text = text.substring(0, 16) + "...";
            }
            sb.append(text);
        }
        return sb.toString();
    }

    public String getSimplePositionDescription() {
        StringBuilder sb = new StringBuilder();
        Object obj = this.location;
        if (obj != null) {
            sb.append("at ");
            sb.append(obj);
            sb.append(' ');
        }
        sb.append("[line = ");
        sb.append(getLineNumber());
        sb.append(']');
        return sb.toString();
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int getLineNumber() {
        int i = this.bufferStartLine;
        int i2 = this.position - 1;
        char[] cArr = this.buffer;
        int i3 = 0;
        while (i3 < i2) {
            if (cArr[i3] == '\n') {
                i++;
            }
            i3++;
        }
        while (i3 >= 0) {
            char c = cArr[i3];
            if (c > ' ') {
                break;
            }
            if (c == '\n') {
                i--;
            }
            i3--;
        }
        return i + 1;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int getColumnNumber() {
        int i = this.bufferStartColumn;
        for (int i2 = 0; i2 < this.position; i2++) {
            i = this.buffer[i2] == '\n' ? 0 : i + 1;
        }
        return i + 1;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public boolean isWhitespace() throws XmlPullParserException {
        int i = this.type;
        if (i != 4 && i != 7 && i != 5) {
            throw new XmlPullParserException(ILLEGAL_TYPE, this, null);
        }
        return this.isWhitespace;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getText() {
        int i = this.type;
        if (i < 4) {
            return null;
        }
        if (i == 6 && this.unresolved) {
            return null;
        }
        String str = this.text;
        return str == null ? "" : str;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public char[] getTextCharacters(int[] iArr) {
        String text = getText();
        if (text == null) {
            iArr[0] = -1;
            iArr[1] = -1;
            return null;
        }
        char[] charArray = text.toCharArray();
        iArr[0] = 0;
        iArr[1] = charArray.length;
        return charArray;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getNamespace() {
        return this.namespace;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getName() {
        return this.name;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getPrefix() {
        return this.prefix;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public boolean isEmptyElementTag() throws XmlPullParserException {
        if (this.type != 2) {
            throw new XmlPullParserException(ILLEGAL_TYPE, this, null);
        }
        return this.degenerated;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int getAttributeCount() {
        return this.attributeCount;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getAttributeType(int i) {
        return "CDATA";
    }

    @Override // org.xmlpull.p020v1.XmlPullParser, android.util.AttributeSet
    public String getAttributeNamespace(int i) {
        if (i >= this.attributeCount) {
            throw new IndexOutOfBoundsException();
        }
        return this.attributes[i << 2];
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getAttributeName(int i) {
        if (i >= this.attributeCount) {
            throw new IndexOutOfBoundsException();
        }
        return this.attributes[(i << 2) + 2];
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getAttributePrefix(int i) {
        if (i >= this.attributeCount) {
            throw new IndexOutOfBoundsException();
        }
        return this.attributes[(i << 2) + 1];
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getAttributeValue(int i) {
        if (i >= this.attributeCount) {
            throw new IndexOutOfBoundsException();
        }
        return this.attributes[(i << 2) + 3];
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String getAttributeValue(String str, String str2) {
        for (int i = (this.attributeCount << 2) - 4; i >= 0; i -= 4) {
            if (this.attributes[i + 2].equals(str2) && (str == null || this.attributes[i].equals(str))) {
                return this.attributes[i + 3];
            }
        }
        return null;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int getEventType() throws XmlPullParserException {
        return this.type;
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public int nextTag() throws XmlPullParserException, IOException {
        next();
        if (this.type == 4 && this.isWhitespace) {
            next();
        }
        int i = this.type;
        if (i == 3 || i == 2) {
            return i;
        }
        throw new XmlPullParserException("unexpected type", this, null);
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public void require(int i, String str, String str2) throws XmlPullParserException, IOException {
        if (i != this.type || ((str != null && !str.equals(getNamespace())) || (str2 != null && !str2.equals(getName())))) {
            throw new XmlPullParserException("expected: " + TYPES[i] + " {" + str + "}" + str2, this, null);
        }
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public String nextText() throws XmlPullParserException, IOException {
        String str;
        if (this.type != 2) {
            throw new XmlPullParserException("precondition: START_TAG", this, null);
        }
        next();
        if (this.type == 4) {
            str = getText();
            next();
        } else {
            str = "";
        }
        if (this.type == 3) {
            return str;
        }
        throw new XmlPullParserException("END_TAG expected", this, null);
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public void setFeature(String str, boolean z) throws XmlPullParserException {
        if (XmlPullParser.FEATURE_PROCESS_NAMESPACES.equals(str)) {
            this.processNsp = z;
        } else if (XmlPullParser.FEATURE_PROCESS_DOCDECL.equals(str)) {
            this.processDocDecl = z;
        } else {
            if (FEATURE_RELAXED.equals(str)) {
                this.relaxed = z;
                return;
            }
            throw new XmlPullParserException("unsupported feature: " + str, this, null);
        }
    }

    @Override // org.xmlpull.p020v1.XmlPullParser
    public void setProperty(String str, Object obj) throws XmlPullParserException {
        if (str.equals(PROPERTY_LOCATION)) {
            this.location = String.valueOf(obj);
            return;
        }
        throw new XmlPullParserException("unsupported property: " + str);
    }

    static class ContentSource {
        private final char[] buffer;
        private final int limit;
        private final ContentSource next;
        private final int position;

        ContentSource(ContentSource contentSource, char[] cArr, int i, int i2) {
            this.next = contentSource;
            this.buffer = cArr;
            this.position = i;
            this.limit = i2;
        }
    }

    private void pushContentSource(char[] cArr) {
        this.nextContentSource = new ContentSource(this.nextContentSource, this.buffer, this.position, this.limit);
        this.buffer = cArr;
        this.position = 0;
        this.limit = cArr.length;
    }

    private void popContentSource() {
        this.buffer = this.nextContentSource.buffer;
        this.position = this.nextContentSource.position;
        this.limit = this.nextContentSource.limit;
        this.nextContentSource = this.nextContentSource.next;
    }
}
