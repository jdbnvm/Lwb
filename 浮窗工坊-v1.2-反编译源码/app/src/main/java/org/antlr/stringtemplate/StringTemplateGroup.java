package org.antlr.stringtemplate;

import java.io.BufferedReader;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.io.UnsupportedEncodingException;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.antlr.stringtemplate.language.GroupLexer;
import org.antlr.stringtemplate.language.GroupParser;

/* loaded from: classes3.dex */
public class StringTemplateGroup {
    public static StringTemplateErrorListener DEFAULT_ERROR_LISTENER;
    protected static final StringTemplate NOT_FOUND_ST;
    static /* synthetic */ Class class$java$io$Writer;

    /* renamed from: class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer */
    static /* synthetic */ Class f387x1bad0387;
    static /* synthetic */ Class class$org$antlr$stringtemplate$language$DefaultTemplateLexer;
    protected static Class defaultTemplateLexerClass;
    private static StringTemplateGroupLoader groupLoader;
    protected static Map nameToGroupMap;
    protected static Map nameToInterfaceMap;
    protected Map attributeRenderers;
    protected boolean debugTemplateOutput;
    String fileCharEncoding;
    protected List interfaces;
    protected long lastCheckedDisk;
    protected StringTemplateErrorListener listener;
    protected Map maps;
    protected String name;
    protected Set noDebugStartStopStrings;
    protected int refreshIntervalInSeconds;
    protected String rootDir;
    protected StringTemplateGroup superGroup;
    protected Class templateLexerClass;
    protected Map templates;
    protected boolean templatesDefinedInGroupFile;
    protected Class userSpecifiedWriter;

    static {
        Class cls = class$org$antlr$stringtemplate$language$DefaultTemplateLexer;
        if (cls == null) {
            cls = class$("org.antlr.stringtemplate.language.DefaultTemplateLexer");
            class$org$antlr$stringtemplate$language$DefaultTemplateLexer = cls;
        }
        defaultTemplateLexerClass = cls;
        nameToGroupMap = Collections.synchronizedMap(new HashMap());
        nameToInterfaceMap = Collections.synchronizedMap(new HashMap());
        groupLoader = null;
        DEFAULT_ERROR_LISTENER = new StringTemplateErrorListener() { // from class: org.antlr.stringtemplate.StringTemplateGroup.1
            @Override // org.antlr.stringtemplate.StringTemplateErrorListener
            public void error(String str, Throwable th) {
                System.err.println(str);
                if (th != null) {
                    th.printStackTrace(System.err);
                }
            }

            @Override // org.antlr.stringtemplate.StringTemplateErrorListener
            public void warning(String str) {
                System.out.println(str);
            }
        };
        NOT_FOUND_ST = new StringTemplate();
    }

    static /* synthetic */ Class class$(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError().initCause(e);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public StringTemplateGroup(String str, String str2) {
        this(str, str2, r0);
        Class cls = class$org$antlr$stringtemplate$language$DefaultTemplateLexer;
        if (cls == null) {
            cls = class$("org.antlr.stringtemplate.language.DefaultTemplateLexer");
            class$org$antlr$stringtemplate$language$DefaultTemplateLexer = cls;
        }
    }

    public StringTemplateGroup(String str, String str2, Class cls) {
        this.templates = new HashMap();
        this.maps = new HashMap();
        this.templateLexerClass = null;
        this.rootDir = null;
        this.superGroup = null;
        this.interfaces = null;
        this.templatesDefinedInGroupFile = false;
        this.debugTemplateOutput = false;
        this.listener = DEFAULT_ERROR_LISTENER;
        this.refreshIntervalInSeconds = 2147483;
        this.lastCheckedDisk = 0L;
        this.fileCharEncoding = System.getProperty("file.encoding");
        this.name = str;
        this.rootDir = str2;
        this.lastCheckedDisk = System.currentTimeMillis();
        nameToGroupMap.put(str, this);
        this.templateLexerClass = cls;
    }

    public StringTemplateGroup(String str) {
        this(str, (String) null, (Class) null);
    }

    public StringTemplateGroup(String str, Class cls) {
        this(str, (String) null, cls);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public StringTemplateGroup(Reader reader) {
        this(reader, r0, DEFAULT_ERROR_LISTENER, null);
        Class cls = f387x1bad0387;
        if (cls == null) {
            cls = class$("org.antlr.stringtemplate.language.AngleBracketTemplateLexer");
            f387x1bad0387 = cls;
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public StringTemplateGroup(Reader reader, StringTemplateErrorListener stringTemplateErrorListener) {
        this(reader, r0, stringTemplateErrorListener, null);
        Class cls = f387x1bad0387;
        if (cls == null) {
            cls = class$("org.antlr.stringtemplate.language.AngleBracketTemplateLexer");
            f387x1bad0387 = cls;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public StringTemplateGroup(Reader reader, Class cls) {
        this(reader, cls, null, null);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public StringTemplateGroup(Reader reader, Class cls, StringTemplateErrorListener stringTemplateErrorListener) {
        this(reader, cls, stringTemplateErrorListener, null);
    }

    public StringTemplateGroup(Reader reader, Class cls, StringTemplateErrorListener stringTemplateErrorListener, StringTemplateGroup stringTemplateGroup) {
        this.templates = new HashMap();
        this.maps = new HashMap();
        this.templateLexerClass = null;
        this.rootDir = null;
        this.superGroup = null;
        this.interfaces = null;
        this.templatesDefinedInGroupFile = false;
        this.debugTemplateOutput = false;
        this.listener = DEFAULT_ERROR_LISTENER;
        this.refreshIntervalInSeconds = 2147483;
        this.lastCheckedDisk = 0L;
        this.fileCharEncoding = System.getProperty("file.encoding");
        this.templatesDefinedInGroupFile = true;
        if (cls == null && (cls = f387x1bad0387) == null) {
            cls = class$("org.antlr.stringtemplate.language.AngleBracketTemplateLexer");
            f387x1bad0387 = cls;
        }
        this.templateLexerClass = cls;
        if (stringTemplateErrorListener != null) {
            this.listener = stringTemplateErrorListener;
        }
        setSuperGroup(stringTemplateGroup);
        parseGroup(reader);
        nameToGroupMap.put(this.name, this);
        verifyInterfaceImplementations();
    }

    public Class getTemplateLexerClass() {
        Class cls = this.templateLexerClass;
        return cls != null ? cls : defaultTemplateLexerClass;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public void setSuperGroup(StringTemplateGroup stringTemplateGroup) {
        this.superGroup = stringTemplateGroup;
    }

    public void setSuperGroup(String str) {
        StringTemplateGroup stringTemplateGroup = (StringTemplateGroup) nameToGroupMap.get(str);
        if (stringTemplateGroup != null) {
            setSuperGroup(stringTemplateGroup);
            return;
        }
        StringTemplateGroup loadGroup = loadGroup(str, this.templateLexerClass, null);
        if (loadGroup != null) {
            nameToGroupMap.put(str, loadGroup);
            setSuperGroup(loadGroup);
        } else if (groupLoader == null) {
            this.listener.error("no group loader registered", null);
        }
    }

    public void implementInterface(StringTemplateGroupInterface stringTemplateGroupInterface) {
        if (this.interfaces == null) {
            this.interfaces = new ArrayList();
        }
        this.interfaces.add(stringTemplateGroupInterface);
    }

    public void implementInterface(String str) {
        StringTemplateGroupInterface stringTemplateGroupInterface = (StringTemplateGroupInterface) nameToInterfaceMap.get(str);
        if (stringTemplateGroupInterface != null) {
            implementInterface(stringTemplateGroupInterface);
            return;
        }
        StringTemplateGroupInterface loadInterface = loadInterface(str);
        if (loadInterface != null) {
            nameToInterfaceMap.put(str, loadInterface);
            implementInterface(loadInterface);
        } else if (groupLoader == null) {
            this.listener.error("no group loader registered", null);
        }
    }

    public StringTemplateGroup getSuperGroup() {
        return this.superGroup;
    }

    public String getGroupHierarchyStackString() {
        LinkedList linkedList = new LinkedList();
        while (this != null) {
            linkedList.add(0, this.name);
            this = this.superGroup;
        }
        return linkedList.toString().replaceAll(",", "");
    }

    public String getRootDir() {
        return this.rootDir;
    }

    public void setRootDir(String str) {
        this.rootDir = str;
    }

    public StringTemplate createStringTemplate() {
        return new StringTemplate();
    }

    protected StringTemplate getInstanceOf(StringTemplate stringTemplate, String str) throws IllegalArgumentException {
        StringTemplate lookupTemplate = lookupTemplate(stringTemplate, str);
        if (lookupTemplate != null) {
            return lookupTemplate.getInstanceOf();
        }
        return null;
    }

    public StringTemplate getInstanceOf(String str) {
        return getInstanceOf((StringTemplate) null, str);
    }

    public StringTemplate getInstanceOf(String str, Map map) {
        StringTemplate instanceOf = getInstanceOf(str);
        instanceOf.attributes = map;
        return instanceOf;
    }

    public StringTemplate getEmbeddedInstanceOf(StringTemplate stringTemplate, String str) throws IllegalArgumentException {
        StringTemplate instanceOf;
        if (str.startsWith("super.")) {
            instanceOf = stringTemplate.getNativeGroup().getInstanceOf(stringTemplate, str);
        } else {
            instanceOf = getInstanceOf(stringTemplate, str);
        }
        instanceOf.setGroup(this);
        instanceOf.setEnclosingInstance(stringTemplate);
        return instanceOf;
    }

    public synchronized StringTemplate lookupTemplate(StringTemplate stringTemplate, String str) throws IllegalArgumentException {
        StringTemplateGroup stringTemplateGroup;
        if (str.startsWith("super.")) {
            if (this.superGroup != null) {
                return this.superGroup.lookupTemplate(stringTemplate, str.substring(str.indexOf(46) + 1, str.length()));
            }
            throw new IllegalArgumentException(new StringBuffer().append(getName()).append(" has no super group; invalid template: ").append(str).toString());
        }
        checkRefreshInterval();
        StringTemplate stringTemplate2 = (StringTemplate) this.templates.get(str);
        if (stringTemplate2 == null) {
            if (!this.templatesDefinedInGroupFile) {
                stringTemplate2 = loadTemplateFromBeneathRootDirOrCLASSPATH(getFileNameFromTemplateName(str));
            }
            if (stringTemplate2 == null && (stringTemplateGroup = this.superGroup) != null && (stringTemplate2 = stringTemplateGroup.getInstanceOf(str)) != null) {
                stringTemplate2.setGroup(this);
            }
            Map map = this.templates;
            if (stringTemplate2 != null) {
                map.put(str, stringTemplate2);
            } else {
                map.put(str, NOT_FOUND_ST);
                String str2 = "";
                if (stringTemplate != null) {
                    str2 = new StringBuffer("; context is ").append(stringTemplate.getEnclosingInstanceStackString()).toString();
                }
                throw new IllegalArgumentException(new StringBuffer("Can't find template ").append(getFileNameFromTemplateName(str)).append(new StringBuffer().append(str2).append("; group hierarchy is ").append(getGroupHierarchyStackString()).toString()).toString());
            }
        } else if (stringTemplate2 == NOT_FOUND_ST) {
            return null;
        }
        return stringTemplate2;
    }

    public StringTemplate lookupTemplate(String str) {
        return lookupTemplate(null, str);
    }

    protected void checkRefreshInterval() {
        if (this.templatesDefinedInGroupFile) {
            return;
        }
        if (this.refreshIntervalInSeconds == 0 || System.currentTimeMillis() - this.lastCheckedDisk >= this.refreshIntervalInSeconds * 1000) {
            this.templates.clear();
            this.lastCheckedDisk = System.currentTimeMillis();
        }
    }

    protected StringTemplate loadTemplate(String str, BufferedReader bufferedReader) throws IOException {
        String property = System.getProperty("line.separator");
        StringBuffer stringBuffer = new StringBuffer(300);
        while (true) {
            String readLine = bufferedReader.readLine();
            if (readLine == null) {
                break;
            }
            stringBuffer.append(readLine);
            stringBuffer.append(property);
        }
        String trim = stringBuffer.toString().trim();
        if (trim.length() == 0) {
            error(new StringBuffer("no text in template '").append(str).append("'").toString());
            return null;
        }
        return defineTemplate(str, trim);
    }

    protected StringTemplate loadTemplateFromBeneathRootDirOrCLASSPATH(String str) {
        BufferedReader bufferedReader;
        StringBuffer stringBuffer;
        String templateNameFromFileName = getTemplateNameFromFileName(str);
        if (this.rootDir != null) {
            return loadTemplate(templateNameFromFileName, new StringBuffer().append(this.rootDir).append("/").append(str).toString());
        }
        InputStream resourceAsStream = Thread.currentThread().getContextClassLoader().getResourceAsStream(str);
        if (resourceAsStream == null) {
            resourceAsStream = getClass().getClassLoader().getResourceAsStream(str);
        }
        BufferedReader bufferedReader2 = null;
        r4 = null;
        r4 = null;
        StringTemplate stringTemplate = null;
        try {
            if (resourceAsStream == null) {
                return null;
            }
            try {
                bufferedReader = new BufferedReader(getInputStreamReader(resourceAsStream));
                try {
                    stringTemplate = loadTemplate(templateNameFromFileName, bufferedReader);
                } catch (IOException e) {
                    e = e;
                    error(new StringBuffer("Problem reading template file: ").append(str).toString(), e);
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e2) {
                            e = e2;
                            stringBuffer = new StringBuffer("Cannot close template file: ");
                            error(stringBuffer.append(str).toString(), e);
                            return stringTemplate;
                        }
                    }
                    return stringTemplate;
                }
                try {
                    bufferedReader.close();
                } catch (IOException e3) {
                    e = e3;
                    stringBuffer = new StringBuffer("Cannot close template file: ");
                    error(stringBuffer.append(str).toString(), e);
                    return stringTemplate;
                }
            } catch (IOException e4) {
                e = e4;
                bufferedReader = null;
            } catch (Throwable th) {
                th = th;
                if (bufferedReader2 != null) {
                    try {
                        bufferedReader2.close();
                    } catch (IOException e5) {
                        error(new StringBuffer("Cannot close template file: ").append(str).toString(), e5);
                    }
                }
                throw th;
            }
            return stringTemplate;
        } catch (Throwable th2) {
            th = th2;
            bufferedReader2 = bufferedReader;
        }
    }

    public String getFileNameFromTemplateName(String str) {
        return new StringBuffer().append(str).append(".st").toString();
    }

    public String getTemplateNameFromFileName(String str) {
        int lastIndexOf = str.lastIndexOf(".st");
        return lastIndexOf >= 0 ? str.substring(0, lastIndexOf) : str;
    }

    protected StringTemplate loadTemplate(String str, String str2) {
        StringTemplate stringTemplate;
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2 = null;
        StringTemplate stringTemplate2 = null;
        try {
            bufferedReader = new BufferedReader(getInputStreamReader(new FileInputStream(str2)));
        } catch (IOException unused) {
            stringTemplate = null;
        }
        try {
            stringTemplate2 = loadTemplate(str, bufferedReader);
            bufferedReader.close();
            return stringTemplate2;
        } catch (IOException unused2) {
            stringTemplate = stringTemplate2;
            bufferedReader2 = bufferedReader;
            if (bufferedReader2 != null) {
                try {
                    bufferedReader2.close();
                } catch (IOException unused3) {
                    error(new StringBuffer("Cannot close template file: ").append(str2).toString());
                }
            }
            return stringTemplate;
        }
    }

    protected InputStreamReader getInputStreamReader(InputStream inputStream) {
        try {
            return new InputStreamReader(inputStream, this.fileCharEncoding);
        } catch (UnsupportedEncodingException unused) {
            error(new StringBuffer("Invalid file character encoding: ").append(this.fileCharEncoding).toString());
            return null;
        }
    }

    public String getFileCharEncoding() {
        return this.fileCharEncoding;
    }

    public void setFileCharEncoding(String str) {
        this.fileCharEncoding = str;
    }

    public synchronized StringTemplate defineTemplate(String str, String str2) {
        StringTemplate createStringTemplate;
        if (str != null) {
            if (str.indexOf(46) >= 0) {
                throw new IllegalArgumentException("cannot have '.' in template names");
            }
        }
        createStringTemplate = createStringTemplate();
        createStringTemplate.setName(str);
        createStringTemplate.setGroup(this);
        createStringTemplate.setNativeGroup(this);
        createStringTemplate.setTemplate(str2);
        createStringTemplate.setErrorListener(this.listener);
        this.templates.put(str, createStringTemplate);
        return createStringTemplate;
    }

    public StringTemplate defineRegionTemplate(String str, String str2, String str3, int i) {
        StringTemplate defineTemplate = defineTemplate(getMangledRegionName(str, str2), str3);
        defineTemplate.setIsRegion(true);
        defineTemplate.setRegionDefType(i);
        return defineTemplate;
    }

    public StringTemplate defineRegionTemplate(StringTemplate stringTemplate, String str, String str2, int i) {
        StringTemplate defineRegionTemplate = defineRegionTemplate(stringTemplate.getOutermostName(), str, str2, i);
        stringTemplate.getOutermostEnclosingInstance().addRegionName(str);
        return defineRegionTemplate;
    }

    public StringTemplate defineImplicitRegionTemplate(StringTemplate stringTemplate, String str) {
        return defineRegionTemplate(stringTemplate, str, "", 1);
    }

    public String getMangledRegionName(String str, String str2) {
        return new StringBuffer("region__").append(str).append("__").append(str2).toString();
    }

    public String getUnMangledTemplateName(String str) {
        return str.substring("region__".length(), str.lastIndexOf("__"));
    }

    public synchronized StringTemplate defineTemplateAlias(String str, String str2) {
        StringTemplate templateDefinition = getTemplateDefinition(str2);
        if (templateDefinition == null) {
            error(new StringBuffer("cannot alias ").append(str).append(" to undefined template: ").append(str2).toString());
            return null;
        }
        this.templates.put(str, templateDefinition);
        return templateDefinition;
    }

    public synchronized boolean isDefinedInThisGroup(String str) {
        StringTemplate stringTemplate = (StringTemplate) this.templates.get(str);
        if (stringTemplate == null) {
            return false;
        }
        if (stringTemplate.isRegion()) {
            if (stringTemplate.getRegionDefType() == 1) {
                return false;
            }
        }
        return true;
    }

    public synchronized StringTemplate getTemplateDefinition(String str) {
        return (StringTemplate) this.templates.get(str);
    }

    public boolean isDefined(String str) {
        return lookupTemplate(str) != null;
    }

    protected void parseGroup(Reader reader) {
        String str;
        try {
            new GroupParser(new GroupLexer(reader)).group(this);
        } catch (Exception e) {
            if (getName() == null) {
                str = "<unknown>";
            } else {
                str = getName();
            }
            error(new StringBuffer("problem parsing group ").append(str).append(": ").append(e).toString(), e);
        }
    }

    protected void verifyInterfaceImplementations() {
        int i = 0;
        while (true) {
            List list = this.interfaces;
            if (list == null || i >= list.size()) {
                return;
            }
            StringTemplateGroupInterface stringTemplateGroupInterface = (StringTemplateGroupInterface) this.interfaces.get(i);
            List missingTemplates = stringTemplateGroupInterface.getMissingTemplates(this);
            List mismatchedTemplates = stringTemplateGroupInterface.getMismatchedTemplates(this);
            if (missingTemplates != null) {
                error(new StringBuffer("group ").append(getName()).append(" does not satisfy interface ").append(stringTemplateGroupInterface.getName()).append(": missing templates ").append(missingTemplates).toString());
            }
            if (mismatchedTemplates != null) {
                error(new StringBuffer("group ").append(getName()).append(" does not satisfy interface ").append(stringTemplateGroupInterface.getName()).append(": mismatched arguments on these templates ").append(mismatchedTemplates).toString());
            }
            i++;
        }
    }

    public int getRefreshInterval() {
        return this.refreshIntervalInSeconds;
    }

    public void setRefreshInterval(int i) {
        this.refreshIntervalInSeconds = i;
    }

    public void setErrorListener(StringTemplateErrorListener stringTemplateErrorListener) {
        this.listener = stringTemplateErrorListener;
    }

    public StringTemplateErrorListener getErrorListener() {
        return this.listener;
    }

    public void setStringTemplateWriter(Class cls) {
        this.userSpecifiedWriter = cls;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x002e  */
    /* JADX WARN: Removed duplicated region for block: B:13:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public StringTemplateWriter getStringTemplateWriter(Writer writer) {
        StringTemplateWriter stringTemplateWriter;
        Class cls = this.userSpecifiedWriter;
        if (cls != null) {
            try {
                Class<?>[] clsArr = new Class[1];
                Class<?> cls2 = class$java$io$Writer;
                if (cls2 == null) {
                    cls2 = class$("java.io.Writer");
                    class$java$io$Writer = cls2;
                }
                clsArr[0] = cls2;
                stringTemplateWriter = (StringTemplateWriter) cls.getConstructor(clsArr).newInstance(writer);
            } catch (Exception e) {
                error("problems getting StringTemplateWriter", e);
            }
            return stringTemplateWriter != null ? new AutoIndentWriter(writer) : stringTemplateWriter;
        }
        stringTemplateWriter = null;
        if (stringTemplateWriter != null) {
        }
    }

    public void setAttributeRenderers(Map map) {
        this.attributeRenderers = map;
    }

    public void registerRenderer(Class cls, Object obj) {
        Map map = this.attributeRenderers;
        if (map == null) {
            map = Collections.synchronizedMap(new HashMap());
            this.attributeRenderers = map;
        }
        map.put(cls, obj);
    }

    public AttributeRenderer getAttributeRenderer(Class cls) {
        StringTemplateGroup stringTemplateGroup;
        Map map = this.attributeRenderers;
        if (map == null) {
            StringTemplateGroup stringTemplateGroup2 = this.superGroup;
            if (stringTemplateGroup2 == null) {
                return null;
            }
            return stringTemplateGroup2.getAttributeRenderer(cls);
        }
        AttributeRenderer attributeRenderer = (AttributeRenderer) map.get(cls);
        return (attributeRenderer != null || (stringTemplateGroup = this.superGroup) == null) ? attributeRenderer : stringTemplateGroup.getAttributeRenderer(cls);
    }

    public Map getMap(String str) {
        StringTemplateGroup stringTemplateGroup;
        Map map = this.maps;
        if (map == null) {
            StringTemplateGroup stringTemplateGroup2 = this.superGroup;
            if (stringTemplateGroup2 == null) {
                return null;
            }
            return stringTemplateGroup2.getMap(str);
        }
        Map map2 = (Map) map.get(str);
        return (map2 != null || (stringTemplateGroup = this.superGroup) == null) ? map2 : stringTemplateGroup.getMap(str);
    }

    public void defineMap(String str, Map map) {
        this.maps.put(str, map);
    }

    public static void registerDefaultLexer(Class cls) {
        defaultTemplateLexerClass = cls;
    }

    public static void registerGroupLoader(StringTemplateGroupLoader stringTemplateGroupLoader) {
        groupLoader = stringTemplateGroupLoader;
    }

    public static StringTemplateGroup loadGroup(String str) {
        return loadGroup(str, null, null);
    }

    public static StringTemplateGroup loadGroup(String str, StringTemplateGroup stringTemplateGroup) {
        return loadGroup(str, null, stringTemplateGroup);
    }

    public static StringTemplateGroup loadGroup(String str, Class cls, StringTemplateGroup stringTemplateGroup) {
        StringTemplateGroupLoader stringTemplateGroupLoader = groupLoader;
        if (stringTemplateGroupLoader != null) {
            return stringTemplateGroupLoader.loadGroup(str, cls, stringTemplateGroup);
        }
        return null;
    }

    public static StringTemplateGroupInterface loadInterface(String str) {
        StringTemplateGroupLoader stringTemplateGroupLoader = groupLoader;
        if (stringTemplateGroupLoader != null) {
            return stringTemplateGroupLoader.loadInterface(str);
        }
        return null;
    }

    public void error(String str) {
        error(str, null);
    }

    public void error(String str, Exception exc) {
        StringTemplateErrorListener stringTemplateErrorListener = this.listener;
        if (stringTemplateErrorListener != null) {
            stringTemplateErrorListener.error(str, exc);
            return;
        }
        System.err.println(new StringBuffer("StringTemplate: ").append(str).toString());
        if (exc != null) {
            exc.printStackTrace();
        }
    }

    public synchronized Set getTemplateNames() {
        return this.templates.keySet();
    }

    public void emitDebugStartStopStrings(boolean z) {
        this.debugTemplateOutput = z;
    }

    public void doNotEmitDebugStringsForTemplate(String str) {
        if (this.noDebugStartStopStrings == null) {
            this.noDebugStartStopStrings = new HashSet();
        }
        this.noDebugStartStopStrings.add(str);
    }

    public void emitTemplateStartDebugString(StringTemplate stringTemplate, StringTemplateWriter stringTemplateWriter) throws IOException {
        String str;
        Set set = this.noDebugStartStopStrings;
        if (set == null || !set.contains(stringTemplate.getName())) {
            if (!stringTemplate.getName().startsWith("if") && !stringTemplate.getName().startsWith("else")) {
                if (stringTemplate.getNativeGroup() != null) {
                    str = new StringBuffer().append(stringTemplate.getNativeGroup().getName()).append(".").toString();
                } else {
                    str = new StringBuffer().append(stringTemplate.getGroup().getName()).append(".").toString();
                }
            } else {
                str = "";
            }
            stringTemplateWriter.write(new StringBuffer("<").append(str).append(stringTemplate.getName()).append(">").toString());
        }
    }

    public void emitTemplateStopDebugString(StringTemplate stringTemplate, StringTemplateWriter stringTemplateWriter) throws IOException {
        String str;
        Set set = this.noDebugStartStopStrings;
        if (set == null || !set.contains(stringTemplate.getName())) {
            if (!stringTemplate.getName().startsWith("if") && !stringTemplate.getName().startsWith("else")) {
                if (stringTemplate.getNativeGroup() != null) {
                    str = new StringBuffer().append(stringTemplate.getNativeGroup().getName()).append(".").toString();
                } else {
                    str = new StringBuffer().append(stringTemplate.getGroup().getName()).append(".").toString();
                }
            } else {
                str = "";
            }
            stringTemplateWriter.write(new StringBuffer("</").append(str).append(stringTemplate.getName()).append(">").toString());
        }
    }

    public String toString() {
        return toString(true);
    }

    public String toString(boolean z) {
        StringBuffer stringBuffer = new StringBuffer();
        ArrayList<String> arrayList = new ArrayList(this.templates.keySet());
        Collections.sort(arrayList);
        stringBuffer.append(new StringBuffer("group ").append(getName()).append(";\n").toString());
        StringTemplate stringTemplate = new StringTemplate("$args;separator=\",\"$");
        for (String str : arrayList) {
            StringTemplate stringTemplate2 = (StringTemplate) this.templates.get(str);
            if (stringTemplate2 != NOT_FOUND_ST) {
                stringTemplate = stringTemplate.getInstanceOf();
                stringTemplate.setAttribute("args", stringTemplate2.getFormalArguments());
                stringBuffer.append(new StringBuffer().append(str).append("(").append(stringTemplate).append(")").toString());
                if (z) {
                    stringBuffer.append(" ::= <<");
                    stringBuffer.append(stringTemplate2.getTemplate());
                    stringBuffer.append(">>\n");
                } else {
                    stringBuffer.append('\n');
                }
            }
        }
        return stringBuffer.toString();
    }
}
