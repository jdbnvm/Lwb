package com.reandroid.arsc.coder.xml;

import java.io.File;

/* loaded from: classes2.dex */
public class XmlEncodeUtil {
    public static String getQualifiersFromValuesXml(File file) {
        String name = file.getParentFile().getName();
        int indexOf = name.indexOf(45);
        if (indexOf > 0) {
            return name.substring(indexOf);
        }
        return "";
    }

    public static String getTypeFromValuesXml(File file) {
        String substring = file.getName().substring(0, r2.length() - 4);
        return (substring.equals("plurals") || !substring.endsWith("s")) ? substring : substring.substring(0, substring.length() - 1);
    }
}
