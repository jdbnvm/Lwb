package com.reandroid.utils.p014io;

import com.beust.jcommander.Parameters;
import com.reandroid.arsc.ARSCLib;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.channels.FileChannel;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes2.dex */
public class FileUtil {
    private static String[] FILE_SIZE_UNITS;
    private static final Map<String, File> TEMP_DIRS = new HashMap();
    private static String def_prefix;

    public static List<File> listClassesDex(File file) {
        ArrayCollection arrayCollection = new ArrayCollection();
        if (file != null && file.isDirectory()) {
            File[] listFiles = file.listFiles();
            if (listFiles != null) {
                for (File file2 : listFiles) {
                    if (file2.isFile() && getClassesDexNumber(file2) != -1) {
                        arrayCollection.add(file2);
                    }
                }
            }
            arrayCollection.sort(new Comparator() { // from class: com.reandroid.utils.io.FileUtil$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = CompareUtil.compare(FileUtil.getClassesDexNumber((File) obj), FileUtil.getClassesDexNumber((File) obj2));
                    return compare;
                }
            });
        }
        return arrayCollection;
    }

    public static int getClassesDexNumber(File file) {
        if (file != null) {
            return getClassesDexNumber(file.getName());
        }
        return -1;
    }

    public static int getClassesDexNumber(String str) {
        if (str == null) {
            return -1;
        }
        if (str.equals("classes.dex")) {
            return 0;
        }
        if (str.startsWith("classes") && str.endsWith(".dex")) {
            try {
                int parseInt = Integer.parseInt(str.substring("classes".length(), str.length() - ".dex".length()));
                if (parseInt < 2) {
                    return -1;
                }
                return parseInt;
            } catch (NumberFormatException unused) {
            }
        }
        return -1;
    }

    public static File toTmpName(File file) {
        File parentFile = file.getParentFile();
        String str = file.getName() + ".tmp";
        if (parentFile == null) {
            return new File(str);
        }
        return new File(parentFile, str);
    }

    public static File toUniqueTmpName(File file) {
        File file2;
        File parentFile = file.getParentFile();
        String name = file.getName();
        String str = name + ".tmp";
        for (int i = 0; i < Integer.MAX_VALUE; i++) {
            if (parentFile == null) {
                file2 = new File(str);
            } else {
                file2 = new File(parentFile, str);
            }
            if (!file2.exists()) {
                return file2;
            }
            str = name + ".tmp" + i;
        }
        throw new IllegalStateException("Failed to create tmp file tried = 2147483647: " + file);
    }

    public static String combineFilePath(String str, String str2) {
        return combinePath(File.separatorChar, str, str2);
    }

    public static String combineUnixPath(String str, String str2) {
        return combinePath('/', str, str2);
    }

    public static String combinePath(char c, String str, String str2) {
        if (StringsUtil.isEmpty(str)) {
            return str2;
        }
        if (StringsUtil.isEmpty(str2)) {
            return str;
        }
        StringBuilder sb = new StringBuilder(str.length() + str2.length() + 1);
        sb.append(str);
        if (str.charAt(str.length() - 1) != c) {
            sb.append(c);
        }
        sb.append(str2);
        return sb.toString();
    }

    public static String shortPath(File file, int i) {
        File file2 = file;
        while (i > 0) {
            File parentFile = file2.getParentFile();
            if (parentFile == null) {
                break;
            }
            i--;
            file2 = parentFile;
        }
        if (file == file2) {
            return file.getName();
        }
        return file.getAbsolutePath().substring(file2.getAbsolutePath().length() + 1);
    }

    public static String getParent(String str) {
        if (StringsUtil.isEmpty(str)) {
            return StringsUtil.EMPTY;
        }
        int lastIndexOf = str.lastIndexOf(47);
        if (lastIndexOf < 0) {
            lastIndexOf = str.lastIndexOf(92);
        }
        if (lastIndexOf <= 0) {
            return StringsUtil.EMPTY;
        }
        return str.substring(0, lastIndexOf + 1);
    }

    public static String getFileName(String str) {
        if (str == null) {
            return null;
        }
        int lastIndexOf = str.lastIndexOf(47);
        if (lastIndexOf < 0) {
            lastIndexOf = str.lastIndexOf(92);
        }
        return lastIndexOf >= 0 ? str.substring(lastIndexOf + 1) : str;
    }

    public static String getNameWoExtension(File file) {
        return getNameWoExtensionForSimpleName(file.getName());
    }

    public static String getNameWoExtension(String str) {
        return getNameWoExtensionForSimpleName(getFileName(str));
    }

    private static String getNameWoExtensionForSimpleName(String str) {
        if (str.endsWith(".9.png")) {
            return str.substring(0, str.length() - ".9.png".length());
        }
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf < 0 ? str : str.substring(0, lastIndexOf);
    }

    public static String getExtension(File file) {
        return getExtensionForSimpleName(file.getName());
    }

    public static String getExtension(String str) {
        return getExtensionForSimpleName(getFileName(str));
    }

    private static String getExtensionForSimpleName(String str) {
        if (str.endsWith(".9.png")) {
            return ".9.png";
        }
        int lastIndexOf = str.lastIndexOf(46);
        if (lastIndexOf < 0) {
            return StringsUtil.EMPTY;
        }
        return str.substring(lastIndexOf);
    }

    public static String toReadableFileSize(long j) {
        if (j < 0) {
            return Long.toString(j);
        }
        String[] fileSizeUnits = getFileSizeUnits();
        int length = fileSizeUnits.length;
        String str = "";
        long j2 = 1024;
        int i = 0;
        long j3 = 0;
        while (i < length) {
            str = fileSizeUnits[i];
            long j4 = j / j2;
            if (j4 == 0) {
                break;
            }
            j3 = j - (j2 * j4);
            i++;
            j2 = 1000;
            j = j4;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(j);
        if (i != 0) {
            sb.append('.');
            if (j3 < 10) {
                sb.append("00");
            } else if (j3 < 100) {
                sb.append("0");
            }
            sb.append(j3);
        }
        sb.append(str);
        return sb.toString();
    }

    private static String[] getFileSizeUnits() {
        String[] strArr = FILE_SIZE_UNITS;
        if (strArr != null) {
            return strArr;
        }
        String[] strArr2 = {" bytes", " Kb", " Mb", " Gb", " Tb", " Pb"};
        FILE_SIZE_UNITS = strArr2;
        return strArr2;
    }

    public static FileChannel openReadChannel(File file) throws IOException {
        if (!file.isFile()) {
            throw new FileNotFoundException("No such file: " + file);
        }
        return new FileInputStream(file).getChannel();
    }

    public static FileChannel openWriteChannel(File file) throws IOException {
        if (file.isDirectory()) {
            throw new IOException("File is directory: " + file);
        }
        ensureParentDirectory(file);
        if (!file.exists() || file.delete()) {
            file.createNewFile();
        }
        return new FileOutputStream(file).getChannel();
    }

    public static InputStream inputStream(File file) throws IOException {
        if (!file.isFile()) {
            throw new FileNotFoundException("No such file: " + file);
        }
        return new FileInputStream(file);
    }

    public static OutputStream outputStream(File file) throws IOException {
        ensureParentDirectory(file);
        return new FileOutputStream(file);
    }

    public static void ensureParentDirectory(File file) {
        File parentFile = file.getParentFile();
        if (parentFile == null || parentFile.exists()) {
            return;
        }
        parentFile.mkdirs();
    }

    public static void createNewFile(File file) throws IOException {
        ensureParentDirectory(file);
        if (file.isFile()) {
            file.delete();
        }
        file.createNewFile();
    }

    public static void deleteDirectory(File file) {
        if (file.isFile()) {
            file.delete();
            return;
        }
        if (file.isDirectory()) {
            File[] listFiles = file.listFiles();
            if (listFiles == null) {
                file.delete();
                return;
            }
            for (File file2 : listFiles) {
                deleteDirectory(file2);
            }
            file.delete();
        }
    }

    public static void deleteEmptyDirectory(File file) {
        if (file == null || !file.isDirectory()) {
            return;
        }
        File[] listFiles = file.listFiles();
        if (listFiles == null || listFiles.length == 0) {
            file.delete();
            return;
        }
        for (File file2 : listFiles) {
            if (!file2.isDirectory()) {
                return;
            }
            deleteEmptyDirectory(file2);
        }
        deleteIfEmptyDirectory(file);
    }

    private static void deleteIfEmptyDirectory(File file) {
        if (file == null || !file.isDirectory()) {
            return;
        }
        File[] listFiles = file.listFiles();
        if (listFiles == null || listFiles.length == 0) {
            file.delete();
        }
    }

    public static File getTempDir() {
        return getTempDir(null);
    }

    public static File getTempDir(String str) {
        File file;
        synchronized (FileUtil.class) {
            if (str == null) {
                str = getDefRootName();
            }
            Map<String, File> map = TEMP_DIRS;
            file = map.get(str);
            if (file == null) {
                file = getWritableTempDir(str);
                if (file != null) {
                    file.deleteOnExit();
                    map.put(str, file);
                }
            } else if (!file.exists()) {
                file.mkdir();
                file.deleteOnExit();
            }
        }
        return file;
    }

    private static File getWritableTempDir(String str) {
        File writableTempDir = getWritableTempDir(System.getProperty("java.io.tmpdir", null), str);
        if (writableTempDir == null) {
            writableTempDir = getWritableTempDir(System.getProperty("user.home", null), str);
        }
        if (writableTempDir != null) {
            return writableTempDir;
        }
        File file = new File(new File("tmp").getAbsolutePath());
        File parentFile = file.getParentFile();
        if (parentFile != null) {
            file = parentFile;
        }
        return getWritableTempDir(file.getAbsolutePath(), str);
    }

    private static File getWritableTempDir(String str, String str2) {
        if (str == null) {
            return null;
        }
        return getWritableTempDir(new File(str), str2);
    }

    private static File getWritableTempDir(File file, String str) {
        File file2 = new File(file, str);
        if (!file2.isDirectory() && !file2.mkdirs()) {
            return null;
        }
        String str2 = "test_" + System.currentTimeMillis() + Parameters.DEFAULT_OPTION_PREFIXES;
        int i = 0;
        while (true) {
            if (i >= 9999) {
                break;
            }
            File file3 = new File(file2, str2 + i);
            if (file3.exists()) {
                i++;
            } else {
                try {
                    if (file3.createNewFile()) {
                        if (file3.delete()) {
                            return file2;
                        }
                    }
                } catch (IOException unused) {
                }
            }
        }
        return null;
    }

    public static void setDefaultTempPrefix(String str) {
        synchronized (FileUtil.class) {
            if (ObjectsUtil.equals(str, def_prefix)) {
                return;
            }
            String str2 = def_prefix;
            if (str2 != null) {
                TEMP_DIRS.remove(str2);
            }
            def_prefix = str;
        }
    }

    private static String getDefRootName() {
        String str = def_prefix;
        if (str != null) {
            return str;
        }
        String str2 = "tmp_" + ARSCLib.getName() + Parameters.DEFAULT_OPTION_PREFIXES + ARSCLib.getVersion();
        def_prefix = str2;
        return str2;
    }
}
