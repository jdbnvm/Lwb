package org.p017jf.dexlib2;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.DexBackedOdexFile;
import org.p017jf.dexlib2.dexbacked.OatFile;
import org.p017jf.dexlib2.dexbacked.ZipDexContainer;
import org.p017jf.dexlib2.iface.DexFile;
import org.p017jf.dexlib2.iface.MultiDexContainer;
import org.p017jf.dexlib2.writer.pool.DexPool;
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.StringUtils;
import org.p017jf.util.collection.ListUtil;
import org.p017jf.util.p019io.ByteStreams;
import org.p017jf.util.p019io.Files;

/* loaded from: classes3.dex */
public final class DexFileFactory {
    public static DexBackedDexFile loadDexFile(String str, Opcodes opcodes) throws IOException {
        return loadDexFile(new File(str), opcodes);
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0043 A[Catch: all -> 0x0074, TRY_ENTER, TryCatch #3 {all -> 0x0074, blocks: (B:12:0x002c, B:19:0x0031, B:21:0x0036, B:23:0x0043, B:25:0x0049, B:27:0x0053, B:28:0x005e, B:29:0x006d, B:30:0x006e, B:31:0x0073), top: B:11:0x002c }] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0079  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static DexBackedDexFile loadDexFile(File file, Opcodes opcodes) throws IOException {
        OatFile oatFile;
        DexBackedDexFile dexBackedDexFile;
        if (!file.exists()) {
            throw new DexFileNotFoundException("%s does not exist", file.getName());
        }
        try {
            return new DexEntryFinder(file.getPath(), new ZipDexContainer(file, opcodes)).findEntry("classes.dex", true).getDexFile();
        } catch (ZipDexContainer.NotAZipFileException unused) {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            try {
                try {
                    try {
                        try {
                            dexBackedDexFile = DexBackedDexFile.fromInputStream(opcodes, bufferedInputStream);
                        } catch (DexBackedOdexFile.NotAnOdexFile unused2) {
                            oatFile = OatFile.fromInputStream(bufferedInputStream, new FilenameVdexProvider(file));
                            if (oatFile == null) {
                                if (oatFile.isSupportedVersion() == 0) {
                                    throw new UnsupportedOatVersionException(oatFile);
                                }
                                List<DexBackedDexFile> dexFiles = oatFile.getDexFiles();
                                if (dexFiles.size() == 0) {
                                    throw new DexFileNotFoundException("Oat file %s contains no dex files", file.getName());
                                }
                                dexBackedDexFile = dexFiles.get(0);
                                return dexBackedDexFile;
                            }
                            bufferedInputStream.close();
                            throw new UnsupportedFileTypeException("%s is not an apk, dex, odex or oat file.", file.getPath());
                        }
                    } catch (OatFile.NotAnOatFileException unused3) {
                        oatFile = null;
                        if (oatFile == null) {
                        }
                    }
                } finally {
                    bufferedInputStream.close();
                }
            } catch (DexBackedDexFile.NotADexFile unused4) {
                dexBackedDexFile = DexBackedOdexFile.fromInputStream(opcodes, (InputStream) bufferedInputStream);
            }
            return dexBackedDexFile;
        }
    }

    public static MultiDexContainer.DexEntry<? extends DexBackedDexFile> loadDexEntry(File file, String str, boolean z, Opcodes opcodes) throws IOException {
        OatFile oatFile;
        if (!file.exists()) {
            throw new DexFileNotFoundException("Container file %s does not exist", file.getName());
        }
        try {
            return new DexEntryFinder(file.getPath(), new ZipDexContainer(file, opcodes)).findEntry(str, z);
        } catch (ZipDexContainer.NotAZipFileException unused) {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            try {
                try {
                    oatFile = OatFile.fromInputStream(bufferedInputStream, new FilenameVdexProvider(file));
                } finally {
                    bufferedInputStream.close();
                }
            } catch (OatFile.NotAnOatFileException unused2) {
                oatFile = null;
            }
            if (oatFile != null) {
                if (oatFile.isSupportedVersion() == 0) {
                    throw new UnsupportedOatVersionException(oatFile);
                }
                if (oatFile.getDexFiles().size() == 0) {
                    throw new DexFileNotFoundException("Oat file %s contains no dex files", file.getName());
                }
                return new DexEntryFinder(file.getPath(), oatFile).findEntry(str, z);
            }
            bufferedInputStream.close();
            throw new UnsupportedFileTypeException("%s is not an apk or oat file.", file.getPath());
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x004b A[Catch: all -> 0x005b, TRY_ENTER, TRY_LEAVE, TryCatch #3 {all -> 0x005b, blocks: (B:9:0x001c, B:13:0x002d, B:17:0x003e, B:19:0x004b, B:23:0x0055, B:24:0x005a), top: B:8:0x001c }] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0060  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static MultiDexContainer<? extends DexBackedDexFile> loadDexContainer(File file, Opcodes opcodes) throws IOException {
        OatFile oatFile;
        if (!file.exists()) {
            throw new DexFileNotFoundException("%s does not exist", file.getName());
        }
        ZipDexContainer zipDexContainer = new ZipDexContainer(file, opcodes);
        if (zipDexContainer.isZipFile()) {
            return zipDexContainer;
        }
        BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
        try {
            try {
                try {
                    try {
                        return new SingletonMultiDexContainer(file.getPath(), DexBackedDexFile.fromInputStream(opcodes, bufferedInputStream));
                    } catch (DexBackedDexFile.NotADexFile unused) {
                        return new SingletonMultiDexContainer(file.getPath(), DexBackedOdexFile.fromInputStream(opcodes, (InputStream) bufferedInputStream));
                    }
                } catch (DexBackedOdexFile.NotAnOdexFile unused2) {
                    oatFile = OatFile.fromInputStream(bufferedInputStream, new FilenameVdexProvider(file));
                    if (oatFile != null) {
                        bufferedInputStream.close();
                        throw new UnsupportedFileTypeException("%s is not an apk, dex, odex or oat file.", file.getPath());
                    }
                    if (oatFile.isSupportedVersion() != 0) {
                        return oatFile;
                    }
                    throw new UnsupportedOatVersionException(oatFile);
                }
            } catch (OatFile.NotAnOatFileException unused3) {
                oatFile = null;
                if (oatFile != null) {
                }
            }
        } finally {
            bufferedInputStream.close();
        }
    }

    public static void writeDexFile(String str, DexFile dexFile) throws IOException {
        DexPool.writeTo(str, dexFile);
    }

    private DexFileFactory() {
    }

    public static class DexFileNotFoundException extends ExceptionWithContext {
        public DexFileNotFoundException(String str, Object... objArr) {
            super(str, objArr);
        }

        public DexFileNotFoundException(Throwable th, String str, Object... objArr) {
            super(th, str, objArr);
        }
    }

    public static class UnsupportedOatVersionException extends ExceptionWithContext {
        public final OatFile oatFile;

        public UnsupportedOatVersionException(OatFile oatFile) {
            super("Unsupported oat version: %d", Integer.valueOf(oatFile.getOatVersion()));
            this.oatFile = oatFile;
        }
    }

    public static class MultipleMatchingDexEntriesException extends ExceptionWithContext {
        public MultipleMatchingDexEntriesException(String str, Object... objArr) {
            super(String.format(str, objArr), new Object[0]);
        }
    }

    public static class UnsupportedFileTypeException extends ExceptionWithContext {
        public UnsupportedFileTypeException(String str, Object... objArr) {
            super(String.format(str, objArr), new Object[0]);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean fullEntryMatch(String str, String str2) {
        if (str.equals(str2)) {
            return true;
        }
        if (str.charAt(0) == '/') {
            str = str.substring(1);
        }
        if (str2.charAt(0) == '/') {
            str2 = str2.substring(1);
        }
        return str.equals(str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean partialEntryMatch(String str, String str2) {
        if (str.equals(str2)) {
            return true;
        }
        if (!str.endsWith(str2)) {
            return false;
        }
        char charAt = str.charAt((str.length() - str2.length()) - 1);
        char charAt2 = str2.charAt(0);
        return charAt2 == ':' || charAt2 == '/' || charAt2 == '!' || charAt == ':' || charAt == '/' || charAt == '!';
    }

    protected static class DexEntryFinder {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final MultiDexContainer<? extends DexBackedDexFile> dexContainer;
        private final String filename;

        public DexEntryFinder(String str, MultiDexContainer<? extends DexBackedDexFile> multiDexContainer) {
            this.filename = str;
            this.dexContainer = multiDexContainer;
        }

        public MultiDexContainer.DexEntry<? extends DexBackedDexFile> findEntry(String str, boolean z) throws IOException {
            if (z) {
                try {
                    MultiDexContainer.DexEntry<? extends DexBackedDexFile> entry2 = this.dexContainer.getEntry2(str);
                    if (entry2 != null) {
                        return entry2;
                    }
                    throw new DexFileNotFoundException("Could not find entry %s in %s.", str, this.filename);
                } catch (DexBackedDexFile.NotADexFile unused) {
                    throw new UnsupportedFileTypeException("Entry %s in %s is not a dex file", str, this.filename);
                }
            }
            ArrayList newArrayList = ListUtil.newArrayList();
            ArrayList newArrayList2 = ListUtil.newArrayList();
            ArrayList newArrayList3 = ListUtil.newArrayList();
            ArrayList newArrayList4 = ListUtil.newArrayList();
            for (String str2 : this.dexContainer.getDexEntryNames()) {
                if (!DexFileFactory.fullEntryMatch(str2, str)) {
                    if (DexFileFactory.partialEntryMatch(str2, str)) {
                        newArrayList3.add(str2);
                        newArrayList4.add(this.dexContainer.getEntry2(str2));
                    }
                } else {
                    newArrayList.add(str2);
                    newArrayList2.add(this.dexContainer.getEntry2(str2));
                }
            }
            if (newArrayList2.size() == 1) {
                try {
                    return (MultiDexContainer.DexEntry) newArrayList2.get(0);
                } catch (DexBackedDexFile.NotADexFile unused2) {
                    throw new UnsupportedFileTypeException("Entry %s in %s is not a dex file", newArrayList.get(0), this.filename);
                }
            }
            if (newArrayList2.size() > 1) {
                throw new MultipleMatchingDexEntriesException(String.format("Multiple entries in %s match %s: %s", this.filename, str, StringUtils.join(", ", newArrayList)), new Object[0]);
            }
            if (newArrayList4.size() == 0) {
                throw new DexFileNotFoundException("Could not find a dex entry in %s matching %s", this.filename, str);
            }
            if (newArrayList4.size() > 1) {
                throw new MultipleMatchingDexEntriesException(String.format("Multiple dex entries in %s match %s: %s", this.filename, str, StringUtils.join(", ", newArrayList3)), new Object[0]);
            }
            return (MultiDexContainer.DexEntry) newArrayList4.get(0);
        }
    }

    private static class SingletonMultiDexContainer implements MultiDexContainer<DexBackedDexFile> {
        private final DexBackedDexFile dexFile;
        private final String entryName;

        public SingletonMultiDexContainer(String str, DexBackedDexFile dexBackedDexFile) {
            this.entryName = str;
            this.dexFile = dexBackedDexFile;
        }

        @Override // org.p017jf.dexlib2.iface.MultiDexContainer
        public List<String> getDexEntryNames() {
            return ListUtil.m370of(this.entryName);
        }

        @Override // org.p017jf.dexlib2.iface.MultiDexContainer
        /* renamed from: getEntry */
        public MultiDexContainer.DexEntry<DexBackedDexFile> getEntry2(final String str) {
            if (str.equals(this.entryName)) {
                return new MultiDexContainer.DexEntry<DexBackedDexFile>() { // from class: org.jf.dexlib2.DexFileFactory.SingletonMultiDexContainer.1
                    @Override // org.jf.dexlib2.iface.MultiDexContainer.DexEntry
                    public String getEntryName() {
                        return str;
                    }

                    /* JADX WARN: Can't rename method to resolve collision */
                    @Override // org.jf.dexlib2.iface.MultiDexContainer.DexEntry
                    public DexBackedDexFile getDexFile() {
                        return SingletonMultiDexContainer.this.dexFile;
                    }

                    @Override // org.jf.dexlib2.iface.MultiDexContainer.DexEntry
                    public MultiDexContainer<? extends DexBackedDexFile> getContainer() {
                        return SingletonMultiDexContainer.this;
                    }
                };
            }
            return null;
        }
    }

    public static class FilenameVdexProvider implements OatFile.VdexProvider {
        private byte[] buf = null;
        private boolean loadedVdex = false;
        private final File vdexFile;

        public FilenameVdexProvider(File file) {
            this.vdexFile = new File(file.getAbsoluteFile().getParentFile(), Files.getNameWithoutExtension(file) + ".vdex");
        }

        @Override // org.jf.dexlib2.dexbacked.OatFile.VdexProvider
        public byte[] getVdex() {
            File parentFile;
            if (!this.loadedVdex) {
                File file = this.vdexFile;
                if (!file.exists() && (parentFile = file.getParentFile().getParentFile()) != null) {
                    file = new File(parentFile, this.vdexFile.getName());
                }
                if (file.exists()) {
                    try {
                        this.buf = ByteStreams.toByteArray(new FileInputStream(file));
                    } catch (FileNotFoundException unused) {
                        this.buf = null;
                    } catch (IOException e) {
                        throw new RuntimeException(e);
                    }
                }
                this.loadedVdex = true;
            }
            return this.buf;
        }
    }
}
