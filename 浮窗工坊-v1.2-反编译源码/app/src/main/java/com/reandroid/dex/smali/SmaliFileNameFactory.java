package com.reandroid.dex.smali;

import com.reandroid.dex.key.TypeKey;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.IntBuffer;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/* loaded from: classes2.dex */
public class SmaliFileNameFactory {
    private static final int MAX_FILENAME_LENGTH = 255;
    private static final int NUMERIC_SUFFIX_RESERVE = 6;
    private static final Pattern reservedFileNameRegex = Pattern.compile("^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\\..*)?$", 2);
    private final CaseSensitivity caseSensitivity;
    private final String fileExtension;
    private final DirectoryEntry top;

    /* JADX INFO: Access modifiers changed from: private */
    public int getMaxFilenameLength() {
        return 249;
    }

    private static int utf8Length(int i) {
        if (i < 128) {
            return 1;
        }
        if (i < 2048) {
            return 2;
        }
        return i < 65536 ? 3 : 4;
    }

    public SmaliFileNameFactory(File file) {
        this(file, ".smali");
    }

    public SmaliFileNameFactory(File file, String str) {
        this.fileExtension = str;
        CaseSensitivity caseSensitivity = new CaseSensitivity();
        this.caseSensitivity = caseSensitivity;
        this.top = new DirectoryEntry(caseSensitivity, file);
    }

    public SmaliFileNameFactory(File file, String str, boolean z, boolean z2) {
        this.fileExtension = str;
        CaseSensitivity caseSensitivity = new CaseSensitivity();
        this.caseSensitivity = caseSensitivity;
        caseSensitivity.setCaseSensitive(z);
        caseSensitivity.setModifyWindowsReservedFilenames(z2);
        this.top = new DirectoryEntry(caseSensitivity, file);
    }

    public File getUniqueFilenameForClass(TypeKey typeKey) throws IOException {
        return getUniqueFilenameForClass(typeKey.getTypeName());
    }

    public File getUniqueFilenameForClass(String str) throws IOException {
        int length = str.length() - 1;
        if (str.charAt(0) != 'L' || str.charAt(length) != ';') {
            throw new RuntimeException("Not a valid dalvik class name");
        }
        int i = 1;
        for (int i2 = 1; i2 < length; i2++) {
            if (str.charAt(i2) == '/') {
                i++;
            }
        }
        String[] strArr = new String[i];
        int i3 = 1;
        int i4 = 1;
        int i5 = 0;
        while (i3 < length) {
            if (str.charAt(i3) == '/') {
                if (i3 - i4 == 0) {
                    throw new RuntimeException("Not a valid dalvik class name: " + str);
                }
                strArr[i5] = str.substring(i4, i3);
                i3++;
                i4 = i3;
                i5++;
            }
            i3++;
        }
        if (i4 >= length) {
            throw new RuntimeException("Not a valid dalvik class name: " + str);
        }
        strArr[i5] = str.substring(i4, str.length() - 1);
        return addUniqueChild(this.top, strArr, 0);
    }

    private File addUniqueChild(DirectoryEntry directoryEntry, String[] strArr, int i) throws IOException {
        if (i == strArr.length - 1) {
            FileEntry fileEntry = new FileEntry(directoryEntry, strArr[i] + this.fileExtension);
            directoryEntry.addChild(fileEntry);
            return new File(directoryEntry.file, fileEntry.getPhysicalName());
        }
        return addUniqueChild((DirectoryEntry) directoryEntry.addChild(new DirectoryEntry(directoryEntry, strArr[i])), strArr, i + 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int utf8Length(String str) {
        int i = 0;
        int i2 = 0;
        while (i < str.length()) {
            int codePointAt = str.codePointAt(i);
            i2 += utf8Length(codePointAt);
            i += Character.charCount(codePointAt);
        }
        return i2;
    }

    static String shortenPathComponent(String str, int i) {
        int i2 = i + 1;
        try {
            IntBuffer asIntBuffer = ByteBuffer.wrap(str.getBytes("UTF-32BE")).asIntBuffer();
            int limit = asIntBuffer.limit();
            int[] iArr = new int[limit];
            asIntBuffer.get(iArr);
            int i3 = limit / 2;
            int i4 = i3 + 1;
            int utf8Length = utf8Length(iArr[i3]);
            if (limit % 2 == 0 && utf8Length < i2) {
                utf8Length += utf8Length(iArr[i4]);
                i4 = i3 + 2;
            }
            while (utf8Length < i2) {
                if (i3 <= 0) {
                    if (i4 >= limit) {
                        break;
                    }
                } else {
                    i3--;
                    utf8Length += utf8Length(iArr[i3]);
                }
                if (utf8Length < i2 && i4 < limit) {
                    utf8Length += utf8Length(iArr[i4]);
                    i4++;
                }
            }
            StringBuilder sb = new StringBuilder();
            for (int i5 = 0; i5 < i3; i5++) {
                sb.appendCodePoint(iArr[i5]);
            }
            sb.append('#');
            while (i4 < limit) {
                sb.appendCodePoint(iArr[i4]);
                i4++;
            }
            return sb.toString();
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isWindows() {
        return System.getProperty("os.name", "").toLowerCase().contains("windows");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isReservedFileName(String str) {
        return reservedFileNameRegex.matcher(str).matches();
    }

    static class CaseSensitivity {
        private boolean caseSensitive;
        private boolean caseSensitivityTested;
        private boolean modifyWindowsReservedFilenames = SmaliFileNameFactory.isWindows();

        public boolean isCaseSensitive(File file) {
            if (!this.caseSensitivityTested) {
                this.caseSensitivityTested = true;
                try {
                    this.caseSensitive = testCaseSensitivity(file);
                } catch (IOException unused) {
                }
            }
            return this.caseSensitive;
        }

        public void setCaseSensitive(boolean z) {
            this.caseSensitivityTested = true;
            this.caseSensitive = z;
        }

        public boolean isModifyWindowsReservedFilenames() {
            return this.modifyWindowsReservedFilenames;
        }

        public void setModifyWindowsReservedFilenames(boolean z) {
            this.modifyWindowsReservedFilenames = z;
        }

        private boolean testCaseSensitivity(File file) throws IOException {
            File file2;
            File file3;
            int i = 1;
            while (true) {
                file2 = new File(file, "test." + i);
                int i2 = i + 1;
                file3 = new File(file, "TEST." + i);
                if (!file2.exists()) {
                    try {
                        if (!file3.exists()) {
                            break;
                        }
                    } catch (IOException e) {
                        throw e;
                    } finally {
                        safeDelete(file2, file3);
                    }
                }
                i = i2;
            }
            FileWriter fileWriter = new FileWriter(file2);
            fileWriter.write("test");
            fileWriter.flush();
            fileWriter.close();
            if (file3.exists()) {
                safeDelete(file2, file3);
            } else {
                if (file3.createNewFile()) {
                    safeDelete(file2, file3);
                } else {
                    try {
                        CharBuffer allocate = CharBuffer.allocate(32);
                        FileReader fileReader = new FileReader(file3);
                        while (fileReader.read(allocate) != -1 && allocate.length() < 4) {
                        }
                        if (allocate.length() == 4) {
                            allocate.toString().equals("test");
                        }
                    } catch (FileNotFoundException unused) {
                    }
                }
                return true;
            }
            return false;
        }

        private void safeDelete(File file, File file2) {
            try {
                file.delete();
            } catch (Exception unused) {
            }
            try {
                file2.delete();
            } catch (Exception unused2) {
            }
        }
    }

    private abstract class FileSystemEntry {
        public final CaseSensitivity caseSensitivity;
        public final String logicalName;
        public final DirectoryEntry parent;
        protected String physicalName;

        protected abstract void createIfNeeded() throws IOException;

        public abstract String getPhysicalNameWithSuffix(int i);

        private FileSystemEntry(CaseSensitivity caseSensitivity, DirectoryEntry directoryEntry, String str) {
            this.physicalName = null;
            this.caseSensitivity = caseSensitivity;
            this.parent = directoryEntry;
            this.logicalName = str;
        }

        public String getNormalizedName(boolean z) {
            DirectoryEntry directoryEntry;
            String str = this.logicalName;
            if (!z && (directoryEntry = this.parent) != null && !directoryEntry.isCaseSensitive()) {
                str = str.toLowerCase();
            }
            if (this.caseSensitivity.isModifyWindowsReservedFilenames() && SmaliFileNameFactory.isReservedFileName(str)) {
                str = SmaliFileNameFactory.addSuffixBeforeExtension(str, "#");
            }
            int utf8Length = SmaliFileNameFactory.utf8Length(str);
            return utf8Length > SmaliFileNameFactory.this.getMaxFilenameLength() ? SmaliFileNameFactory.shortenPathComponent(str, utf8Length - SmaliFileNameFactory.this.getMaxFilenameLength()) : str;
        }

        public String getPhysicalName() {
            return this.physicalName;
        }

        public void setSuffix(int i) throws IOException {
            if (i < 0 || i > 99999) {
                throw new IllegalArgumentException("suffix must be in [0, 100000)");
            }
            if (this.physicalName != null) {
                throw new IllegalStateException("The suffix can only be set once");
            }
            this.physicalName = new File(this.parent.file, getPhysicalNameWithSuffix(i)).getCanonicalFile().getName();
            createIfNeeded();
        }
    }

    private class DirectoryEntry extends FileSystemEntry {
        private final Map<String, Set<FileSystemEntry>> children;
        private File file;
        private final Map<String, Integer> lastSuffixMap;
        private final Map<String, FileSystemEntry> physicalToEntry;

        public DirectoryEntry(CaseSensitivity caseSensitivity, File file) {
            super(caseSensitivity, null, file.getName());
            this.file = null;
            this.children = new HashMap();
            this.physicalToEntry = new HashMap();
            this.lastSuffixMap = new HashMap();
            this.file = file;
            this.physicalName = file.getName();
        }

        public DirectoryEntry(DirectoryEntry directoryEntry, String str) {
            super(directoryEntry.caseSensitivity, directoryEntry, str);
            this.file = null;
            this.children = new HashMap();
            this.physicalToEntry = new HashMap();
            this.lastSuffixMap = new HashMap();
        }

        public synchronized FileSystemEntry addChild(FileSystemEntry fileSystemEntry) throws IOException {
            String normalizedName = fileSystemEntry.getNormalizedName(false);
            Set<FileSystemEntry> set = this.children.get(normalizedName);
            if (set == null) {
                set = new HashSet<>();
                this.children.put(normalizedName, set);
            }
            if (fileSystemEntry instanceof DirectoryEntry) {
                for (FileSystemEntry fileSystemEntry2 : set) {
                    if (fileSystemEntry2.logicalName.equals(fileSystemEntry.logicalName)) {
                        return fileSystemEntry2;
                    }
                }
            }
            Integer num = this.lastSuffixMap.get(normalizedName);
            if (num == null) {
                num = -1;
            }
            int intValue = num.intValue();
            do {
                intValue++;
            } while (this.physicalToEntry.containsKey(new File(this.file, fileSystemEntry.getPhysicalNameWithSuffix(intValue)).getCanonicalFile().getName()));
            fileSystemEntry.setSuffix(intValue);
            this.lastSuffixMap.put(normalizedName, Integer.valueOf(intValue));
            this.physicalToEntry.put(fileSystemEntry.getPhysicalName(), fileSystemEntry);
            set.add(fileSystemEntry);
            return fileSystemEntry;
        }

        @Override // com.reandroid.dex.smali.SmaliFileNameFactory.FileSystemEntry
        public String getPhysicalNameWithSuffix(int i) {
            if (i > 0) {
                return getNormalizedName(true) + "." + i;
            }
            return getNormalizedName(true);
        }

        @Override // com.reandroid.dex.smali.SmaliFileNameFactory.FileSystemEntry
        protected void createIfNeeded() throws IOException {
            String physicalName = getPhysicalName();
            if (this.parent == null || physicalName == null) {
                return;
            }
            File canonicalFile = new File(this.parent.file, physicalName).getCanonicalFile();
            this.file = canonicalFile;
            canonicalFile.mkdirs();
        }

        protected boolean isCaseSensitive() {
            File file;
            if (getPhysicalName() == null || (file = this.file) == null) {
                throw new IllegalStateException("Must call setSuffix() first");
            }
            if (file.exists() && file.isFile() && !file.delete()) {
                throw new IllegalArgumentException("Can't delete  '" + file.getAbsolutePath() + "' to make it into a directory");
            }
            if (!file.exists() && !file.mkdirs()) {
                throw new IllegalArgumentException("Couldn't create directory " + file.getAbsolutePath());
            }
            return this.caseSensitivity.isCaseSensitive(file);
        }
    }

    private class FileEntry extends FileSystemEntry {
        private FileEntry(DirectoryEntry directoryEntry, String str) {
            super(directoryEntry.caseSensitivity, directoryEntry, str);
        }

        @Override // com.reandroid.dex.smali.SmaliFileNameFactory.FileSystemEntry
        public String getPhysicalNameWithSuffix(int i) {
            if (i > 0) {
                return SmaliFileNameFactory.addSuffixBeforeExtension(getNormalizedName(true), "." + Integer.toString(i));
            }
            return getNormalizedName(true);
        }

        @Override // com.reandroid.dex.smali.SmaliFileNameFactory.FileSystemEntry
        protected void createIfNeeded() throws IOException {
            String physicalName = getPhysicalName();
            if (this.parent == null || physicalName == null) {
                return;
            }
            new File(this.parent.file, physicalName).getCanonicalFile().createNewFile();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String addSuffixBeforeExtension(String str, String str2) {
        int lastIndexOf = str.lastIndexOf(46);
        StringBuilder sb = new StringBuilder(str.length() + str2.length() + 1);
        if (lastIndexOf < 0) {
            sb.append(str);
            sb.append(str2);
        } else {
            sb.append(str.subSequence(0, lastIndexOf));
            sb.append(str2);
            sb.append(str.subSequence(lastIndexOf, str.length()));
        }
        return sb.toString();
    }
}
