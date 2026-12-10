package org.p017jf.dexlib2.analysis.reflection.util;

/* loaded from: classes2.dex */
public class ReflectionUtils {
    private static String getPrimitive(String str) {
        if (str == null) {
            return null;
        }
        if (str.equals("boolean")) {
            return "Z";
        }
        if (str.equals("int")) {
            return "I";
        }
        if (str.equals("long")) {
            return "J";
        }
        if (str.equals("double")) {
            return "D";
        }
        if (str.equals("void")) {
            return "V";
        }
        if (str.equals("float")) {
            return "F";
        }
        if (str.equals("char")) {
            return "C";
        }
        if (str.equals("short")) {
            return "S";
        }
        if (str.equals("byte")) {
            return "B";
        }
        return null;
    }

    private static String getJava(String str) {
        if (str == null) {
            return null;
        }
        if (str.equals("Z")) {
            return "boolean";
        }
        if (str.equals("I")) {
            return "int";
        }
        if (str.equals("J")) {
            return "long";
        }
        if (str.equals("D")) {
            return "double";
        }
        if (str.equals("V")) {
            return "void";
        }
        if (str.equals("F")) {
            return "float";
        }
        if (str.equals("C")) {
            return "char";
        }
        if (str.equals("S")) {
            return "short";
        }
        if (str.equals("B")) {
            return "byte";
        }
        return null;
    }

    public static String javaToDexName(String str) {
        if (str.charAt(0) == '[') {
            return str.replace('.', '/');
        }
        String primitive = getPrimitive(str);
        return primitive != null ? primitive : "L" + str.replace('.', '/') + ';';
    }

    public static String dexToJavaName(String str) {
        if (str.charAt(0) == '[') {
            return str.replace('/', '.');
        }
        String java = getJava(str);
        return java != null ? java : str.replace('/', '.').substring(1, str.length() - 1);
    }
}
