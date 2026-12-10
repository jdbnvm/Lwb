package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class PackageKey implements Key {
    public static final PackageKey ROOT = new PackageKey("L");
    private final String name;

    private PackageKey(String str) {
        this.name = str;
    }

    public String getName() {
        return this.name;
    }

    public String getSimpleName() {
        String name = getName();
        int length = name.length();
        if (length < 2) {
            return StringsUtil.EMPTY;
        }
        int i = length - 1;
        int lastIndexOf = name.lastIndexOf(47, length - 2);
        return name.substring(lastIndexOf >= 0 ? 1 + lastIndexOf : 1, i);
    }

    public String getSourceName() {
        String name = getName();
        int length = name.length();
        if (length < 2) {
            return StringsUtil.EMPTY;
        }
        return name.substring(1, length - 1).replace('/', '.');
    }

    public int depth() {
        return StringsUtil.countChar(getName(), '/');
    }

    public PackageKey getParent() {
        String name = getName();
        int length = name.length();
        if (length < 2) {
            return null;
        }
        int lastIndexOf = name.lastIndexOf(47, length - 2);
        if (lastIndexOf < 0) {
            return ROOT;
        }
        return createNew(name.substring(0, lastIndexOf + 1));
    }

    public Iterator<PackageKey> getParents() {
        PackageKey parent = getParent();
        if (parent == null) {
            return EmptyIterator.m187of();
        }
        return CombiningIterator.singleOne(parent, parent.getParents());
    }

    public PackageKey replace(PackageKey packageKey, PackageKey packageKey2) {
        return replace(packageKey, packageKey2, true);
    }

    public PackageKey replace(PackageKey packageKey, PackageKey packageKey2, boolean z) {
        if (packageKey != null && packageKey2 != null && !packageKey.equals(packageKey2)) {
            if (isRootPackage() || packageKey.equals(this)) {
                return packageKey2;
            }
            if (z) {
                if (packageKey.isRootPackage()) {
                    return createNew(packageKey2.getName() + getName().substring(1));
                }
                String name = packageKey.getName();
                String name2 = getName();
                if (name2.startsWith(name)) {
                    return createNew(packageKey2.getName() + name2.substring(name.length()));
                }
            }
        }
        return this;
    }

    public PackageKey child(String str) {
        if (str.charAt(0) == '/') {
            str = str.substring(1);
        }
        int length = str.length() - 1;
        if (str.charAt(length) == '/') {
            str = str.substring(0, length);
        }
        return str.equals(getSimpleName()) ? this : createNew(getName() + str + "/");
    }

    public TypeKey type(String str) {
        if (str.charAt(0) == '/') {
            str = str.substring(1);
        }
        int length = str.length() - 1;
        if (str.charAt(length) == ';') {
            str = str.substring(0, length);
        }
        return TypeKey.create(getName() + str + ";");
    }

    public PackageKey changeSimpleName(String str) {
        if (!isRootPackage()) {
            if (str.charAt(0) == '/') {
                str = str.substring(1);
            }
            int length = str.length() - 1;
            if (str.charAt(length) == '/') {
                str = str.substring(0, length);
            }
            if (!str.equals(getSimpleName())) {
                return createNew(getParent().getName() + str + "/");
            }
        }
        return this;
    }

    public boolean isRootPackage() {
        return "L".equals(getName());
    }

    public boolean isChildOf(PackageKey packageKey) {
        if (packageKey != null && packageKey != this) {
            String name = getName();
            String name2 = packageKey.getName();
            if (name.startsWith(name2) && !name.equals(name2) && name.lastIndexOf(47, name.length() - 2) == name2.length()) {
                return true;
            }
        }
        return false;
    }

    public boolean contains(PackageKey packageKey) {
        if (packageKey == null) {
            return false;
        }
        if (packageKey.isRootPackage()) {
            return true;
        }
        return getName().startsWith(packageKey.getName());
    }

    public boolean equalsPackage(String str) {
        return getName().equals(str);
    }

    public boolean equalsPackage(TypeKey typeKey) {
        return getName().equals(getPackageName(typeKey));
    }

    public boolean contains(String str) {
        if (str == null) {
            return false;
        }
        return getName().startsWith(str);
    }

    public boolean contains(TypeKey typeKey) {
        if (getPackageName(typeKey) == null) {
            return false;
        }
        return contains(getPackageName(typeKey));
    }

    @Override // com.reandroid.dex.key.Key
    public PackageKey replaceKey(Key key, Key key2) {
        return ((key instanceof PackageKey) && (key2 instanceof PackageKey)) ? replace((PackageKey) key, (PackageKey) key2, false) : this;
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<PackageKey> contents() {
        return CombiningIterator.singleOne(this, getParents());
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getName());
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof PackageKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        return CompareUtil.compare(getName(), ((PackageKey) obj).getName());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof PackageKey) {
            return getName().equals(((PackageKey) obj).getName());
        }
        return false;
    }

    public int hashCode() {
        return getName().hashCode();
    }

    public String toString() {
        return getName();
    }

    /* renamed from: of */
    public static PackageKey m141of(TypeKey typeKey) {
        return createNew(getPackageName(typeKey));
    }

    /* renamed from: of */
    public static PackageKey m142of(String str) {
        if (str == null) {
            return null;
        }
        String convertSourceName = convertSourceName(removeArray(str));
        if ("L".equals(convertSourceName)) {
            return ROOT;
        }
        int length = convertSourceName.length();
        if (length >= 3 && convertSourceName.charAt(0) == 'L' && convertSourceName.charAt(length - 1) == '/') {
            return createNew(convertSourceName);
        }
        return null;
    }

    public static PackageKey readOrNull(SmaliReader smaliReader) {
        smaliReader.skipWhitespacesOrComment();
        PackageKey packageKey = null;
        if (!smaliReader.finished() && smaliReader.get() == 76) {
            int indexOfLineEnd = smaliReader.indexOfLineEnd();
            int indexOfWhiteSpace = smaliReader.indexOfWhiteSpace();
            if (indexOfWhiteSpace >= 0 && indexOfWhiteSpace <= indexOfLineEnd) {
                int position = smaliReader.position();
                int i = indexOfWhiteSpace - position;
                char ascii = smaliReader.getASCII(indexOfWhiteSpace - 1);
                if (ascii != '/' && i != 1 && ascii != 'L') {
                    return null;
                }
                packageKey = m142of(smaliReader.readString(i));
                if (packageKey == null) {
                    smaliReader.position(position);
                }
            }
        }
        return packageKey;
    }

    private static PackageKey createNew(String str) {
        if (str == null) {
            return null;
        }
        if (str.equals("L")) {
            return ROOT;
        }
        return new PackageKey(str);
    }

    private static String convertSourceName(String str) {
        if ("L".equals(str) || str.indexOf(47) >= 0) {
            return str;
        }
        String replace = str.replace('.', '/');
        int length = replace.length();
        StringBuilder sb = new StringBuilder(length + 2);
        sb.append('L');
        sb.append(replace);
        if (sb.charAt(length) != '/') {
            sb.append('/');
        }
        return sb.toString();
    }

    private static String removeArray(String str) {
        int length = str.length();
        int i = 0;
        while (i < length && str.charAt(i) == '[') {
            i++;
        }
        return i != 0 ? str.substring(i) : str;
    }

    public static String getPackageName(TypeKey typeKey) {
        if (typeKey != null && !typeKey.isPrimitive()) {
            String removeArray = removeArray(typeKey.getTypeName());
            if (removeArray.length() >= 2 && removeArray.charAt(0) == 'L') {
                int lastIndexOf = removeArray.lastIndexOf(47);
                if (lastIndexOf < 0) {
                    return "L";
                }
                return removeArray.substring(0, lastIndexOf + 1);
            }
        }
        return null;
    }
}
