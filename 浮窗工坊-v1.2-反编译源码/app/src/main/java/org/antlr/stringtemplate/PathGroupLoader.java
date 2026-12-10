package org.antlr.stringtemplate;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.List;
import java.util.StringTokenizer;

/* loaded from: classes3.dex */
public class PathGroupLoader implements StringTemplateGroupLoader {

    /* renamed from: class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer */
    static /* synthetic */ Class f386x1bad0387;
    protected List dirs;
    protected StringTemplateErrorListener errors;
    String fileCharEncoding;

    public PathGroupLoader(StringTemplateErrorListener stringTemplateErrorListener) {
        this.dirs = null;
        this.errors = null;
        this.fileCharEncoding = System.getProperty("file.encoding");
        this.errors = stringTemplateErrorListener;
    }

    public PathGroupLoader(String str, StringTemplateErrorListener stringTemplateErrorListener) {
        this.dirs = null;
        this.errors = null;
        this.fileCharEncoding = System.getProperty("file.encoding");
        this.errors = stringTemplateErrorListener;
        StringTokenizer stringTokenizer = new StringTokenizer(str, ":", false);
        while (stringTokenizer.hasMoreElements()) {
            String str2 = (String) stringTokenizer.nextElement();
            if (this.dirs == null) {
                this.dirs = new ArrayList();
            }
            this.dirs.add(str2);
        }
    }

    @Override // org.antlr.stringtemplate.StringTemplateGroupLoader
    public StringTemplateGroup loadGroup(String str, Class cls, StringTemplateGroup stringTemplateGroup) {
        StringTemplateGroup stringTemplateGroup2;
        BufferedReader locate;
        Class cls2 = f386x1bad0387;
        if (cls2 == null) {
            cls2 = class$("org.antlr.stringtemplate.language.AngleBracketTemplateLexer");
            f386x1bad0387 = cls2;
        }
        if (cls == null) {
            cls = cls2;
        }
        BufferedReader bufferedReader = null;
        try {
            try {
                locate = locate(new StringBuffer().append(str).append(".stg").toString());
            } catch (Throwable th) {
                th = th;
            }
            try {
                try {
                    if (locate == null) {
                        error(new StringBuffer("no such group file ").append(str).append(".stg").toString());
                        if (locate != null) {
                            try {
                                locate.close();
                                return null;
                            } catch (IOException e) {
                                error(new StringBuffer("Cannot close template group file: ").append(str).append(".stg").toString(), e);
                            }
                        }
                        return null;
                    }
                    stringTemplateGroup2 = new StringTemplateGroup(locate, cls, this.errors, stringTemplateGroup);
                    try {
                        locate.close();
                        return stringTemplateGroup2;
                    } catch (IOException e2) {
                        e = e2;
                        bufferedReader = locate;
                        error(new StringBuffer("can't load group ").append(str).toString(), e);
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (IOException e3) {
                                error(new StringBuffer("Cannot close template group file: ").append(str).append(".stg").toString(), e3);
                            }
                        }
                        return stringTemplateGroup2;
                    }
                } catch (IOException e4) {
                    e = e4;
                    stringTemplateGroup2 = null;
                }
            } catch (Throwable th2) {
                th = th2;
                bufferedReader = locate;
                if (bufferedReader != null) {
                    try {
                        bufferedReader.close();
                    } catch (IOException e5) {
                        error(new StringBuffer("Cannot close template group file: ").append(str).append(".stg").toString(), e5);
                    }
                }
                throw th;
            }
        } catch (IOException e6) {
            e = e6;
            stringTemplateGroup2 = null;
        }
    }

    static /* synthetic */ Class class$(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError().initCause(e);
        }
    }

    @Override // org.antlr.stringtemplate.StringTemplateGroupLoader
    public StringTemplateGroup loadGroup(String str, StringTemplateGroup stringTemplateGroup) {
        return loadGroup(str, null, stringTemplateGroup);
    }

    @Override // org.antlr.stringtemplate.StringTemplateGroupLoader
    public StringTemplateGroup loadGroup(String str) {
        return loadGroup(str, null);
    }

    @Override // org.antlr.stringtemplate.StringTemplateGroupLoader
    public StringTemplateGroupInterface loadInterface(String str) {
        try {
            BufferedReader locate = locate(new StringBuffer().append(str).append(".sti").toString());
            if (locate != null) {
                return new StringTemplateGroupInterface(locate, this.errors);
            }
            error(new StringBuffer("no such interface file ").append(str).append(".sti").toString());
            return null;
        } catch (IOException e) {
            error(new StringBuffer("can't load interface ").append(str).toString(), e);
            return null;
        }
    }

    protected BufferedReader locate(String str) throws IOException {
        for (int i = 0; i < this.dirs.size(); i++) {
            String stringBuffer = new StringBuffer().append((String) this.dirs.get(i)).append("/").append(str).toString();
            if (new File(stringBuffer).exists()) {
                return new BufferedReader(getInputStreamReader(new FileInputStream(stringBuffer)));
            }
        }
        return null;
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

    public void error(String str) {
        error(str, null);
    }

    public void error(String str, Exception exc) {
        StringTemplateErrorListener stringTemplateErrorListener = this.errors;
        if (stringTemplateErrorListener != null) {
            stringTemplateErrorListener.error(str, exc);
            return;
        }
        System.err.println(new StringBuffer("StringTemplate: ").append(str).toString());
        if (exc != null) {
            exc.printStackTrace();
        }
    }
}
