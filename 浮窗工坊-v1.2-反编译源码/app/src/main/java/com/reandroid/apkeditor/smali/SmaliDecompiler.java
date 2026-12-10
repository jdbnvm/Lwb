package com.reandroid.apkeditor.smali;

import com.reandroid.apk.APKLogger;
import com.reandroid.apk.ApkModule;
import com.reandroid.apk.DexDecoder;
import com.reandroid.apk.DexFileInputSource;
import com.reandroid.apkeditor.Options;
import com.reandroid.apkeditor.decompile.DecompileOptions;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.dex.model.DexDirectory;
import com.reandroid.dex.model.DexFile;
import com.reandroid.dex.sections.MapList;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriterSetting;
import com.reandroid.dex.smali.formatters.ResourceIdComment;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.Locale;
import java.util.function.Predicate;
import org.p017jf.baksmali.Baksmali;
import org.p017jf.baksmali.BaksmaliOptions;
import org.p017jf.dexlib2.Opcodes;
import org.p017jf.dexlib2.VersionMap;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.raw.HeaderItem;

/* loaded from: classes2.dex */
public class SmaliDecompiler implements DexDecoder {
    private APKLogger apkLogger;
    private final DecompileOptions decompileOptions;
    private ResourceComment mComment;
    private Opcodes mCurrentOpcodes;
    private boolean mDexForCommentLoaded;
    private SmaliWriterSetting smaliWriterSetting;
    private final TableBlock tableBlock;

    public SmaliDecompiler(TableBlock tableBlock, DecompileOptions decompileOptions) {
        this.tableBlock = tableBlock;
        this.decompileOptions = decompileOptions;
    }

    @Override // com.reandroid.apk.DexDecoder
    public void decodeDex(DexFileInputSource dexFileInputSource, File file) throws IOException {
        if (Options.DEX_LIB_INTERNAL.equals(this.decompileOptions.dexLib)) {
            disassembleWithInternalDexLib(dexFileInputSource, file);
        } else {
            disassembleWithJesusFrekeLib(dexFileInputSource, file);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.apk.DexDecoder
    public void decodeDex(ApkModule apkModule, File file) throws IOException {
        Object[] objArr;
        if (!Options.DEX_LIB_INTERNAL.equals(this.decompileOptions.dexLib)) {
            super.decodeDex(apkModule, file);
            return;
        }
        DexDirectory dexDirectory = (DexDirectory) apkModule.getTag(DexDirectory.class);
        boolean z = true;
        if (dexDirectory == null) {
            int size = apkModule.listDexFiles().size();
            logMessage("Dex files: " + size);
            if (size > this.decompileOptions.loadDex) {
                DexDirectory loadMinimalDexForComment = size < this.decompileOptions.loadDex * 5 ? loadMinimalDexForComment(apkModule) : null;
                super.decodeDex(apkModule, file);
                if (loadMinimalDexForComment != null) {
                    loadMinimalDexForComment.close();
                    return;
                }
                return;
            }
            logMessage("Loading full dex files ...");
            dexDirectory = DexDirectory.fromZip(apkModule.getZipEntryMap(), this.decompileOptions.noDexDebug ? new Predicate() { // from class: com.reandroid.apkeditor.smali.SmaliDecompiler$$ExternalSyntheticLambda1
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return SmaliDecompiler.lambda$decodeDex$0((SectionType) obj);
                }
            } : null);
            if (this.decompileOptions.noDexDebug && isDebugRemoved(dexDirectory)) {
                objArr = true;
                if (!removeAnnotations(dexDirectory) && objArr == false) {
                    z = false;
                }
                File smaliRoot = toSmaliRoot(file);
                SmaliWriterSetting smaliWriterSetting = getSmaliWriterSetting(dexDirectory);
                dexDirectory.writeSmali(smaliWriterSetting, smaliRoot, new Predicate() { // from class: com.reandroid.apkeditor.smali.SmaliDecompiler$$ExternalSyntheticLambda2
                    @Override // java.util.function.Predicate
                    public final boolean test(Object obj) {
                        return SmaliDecompiler.this.logBaksmaliDex((DexFile) obj);
                    }
                });
                smaliWriterSetting.clearClassComments();
                smaliWriterSetting.clearMethodComments();
                dexDirectory.close();
                if (!z || this.decompileOptions.noCache) {
                }
                Iterator<DexFileInputSource> it = apkModule.listDexFiles().iterator();
                while (it.hasNext()) {
                    writeDexCache(it.next(), file);
                }
                return;
            }
        }
        objArr = false;
        if (!removeAnnotations(dexDirectory)) {
            z = false;
        }
        File smaliRoot2 = toSmaliRoot(file);
        SmaliWriterSetting smaliWriterSetting2 = getSmaliWriterSetting(dexDirectory);
        dexDirectory.writeSmali(smaliWriterSetting2, smaliRoot2, new Predicate() { // from class: com.reandroid.apkeditor.smali.SmaliDecompiler$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return SmaliDecompiler.this.logBaksmaliDex((DexFile) obj);
            }
        });
        smaliWriterSetting2.clearClassComments();
        smaliWriterSetting2.clearMethodComments();
        dexDirectory.close();
        if (z) {
        }
    }

    static /* synthetic */ boolean lambda$decodeDex$0(SectionType sectionType) {
        return sectionType != SectionType.DEBUG_INFO;
    }

    boolean logBaksmaliDex(DexFile dexFile) {
        int size = dexFile.size();
        logMessage("Baksmali: v0" + dexFile.getVersion() + (size > 1 ? "/" + size : "") + "<" + dexFile.getDexClassesCount() + "> " + dexFile.getSimpleName());
        return true;
    }

    private DexDirectory loadMinimalDexForComment(ApkModule apkModule) throws IOException {
        if (!this.decompileOptions.containsCommentLevel(DecompileOptions.COMMENT_LEVEL_DETAIL)) {
            return null;
        }
        logMessage("Loading basic structures of dex ...");
        DexDirectory fromZip = DexDirectory.fromZip(apkModule.getZipEntryMap(), SectionType.minimal());
        this.mDexForCommentLoaded = false;
        getSmaliWriterSetting(fromZip);
        this.mDexForCommentLoaded = true;
        return fromZip;
    }

    private void disassembleWithJesusFrekeLib(DexFileInputSource dexFileInputSource, File file) throws IOException {
        logMessage("Baksmali: " + dexFileInputSource.getAlias());
        File outDir = toOutDir(dexFileInputSource, file);
        BaksmaliOptions baksmaliOptions = new BaksmaliOptions();
        baksmaliOptions.localsDirective = true;
        baksmaliOptions.sequentialLabels = true;
        baksmaliOptions.skipDuplicateLineNumbers = true;
        baksmaliOptions.debugInfo = !this.decompileOptions.noDexDebug;
        baksmaliOptions.dumpMarkers = this.decompileOptions.dexMarkers;
        baksmaliOptions.setCommentProvider(getComment());
        Baksmali.disassembleDexFile(getInputDexFile(dexFileInputSource, baksmaliOptions), outDir, 1, baksmaliOptions);
        writeDexCache(dexFileInputSource, file);
    }

    private void disassembleWithInternalDexLib(DexFileInputSource dexFileInputSource, File file) throws IOException {
        DexFile read = DexFile.read(dexFileInputSource.openStream(), (Predicate<SectionType<?>>) (this.decompileOptions.noDexDebug ? new Predicate() { // from class: com.reandroid.apkeditor.smali.SmaliDecompiler$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return SmaliDecompiler.lambda$disassembleWithInternalDexLib$1((SectionType) obj);
            }
        } : null));
        read.setSimpleName(dexFileInputSource.getAlias());
        logBaksmaliDex(read);
        boolean z = true;
        boolean z2 = this.decompileOptions.noDexDebug && isDebugRemoved(read);
        if (!removeAnnotations(read) && !z2) {
            z = false;
        }
        SmaliWriterSetting smaliWriterSetting = getSmaliWriterSetting(read);
        read.writeSmali(smaliWriterSetting, new File(toSmaliRoot(file), read.buildSmaliDirectoryName()));
        if (!this.mDexForCommentLoaded) {
            smaliWriterSetting.clearClassComments();
            smaliWriterSetting.clearMethodComments();
        }
        read.close();
        if (z) {
            return;
        }
        writeDexCache(dexFileInputSource, file);
    }

    static /* synthetic */ boolean lambda$disassembleWithInternalDexLib$1(SectionType sectionType) {
        return sectionType != SectionType.DEBUG_INFO;
    }

    private boolean removeAnnotations(DexClassRepository dexClassRepository) {
        Iterator<String> it = this.decompileOptions.removeAnnotations.iterator();
        while (true) {
            boolean z = false;
            while (it.hasNext()) {
                if (dexClassRepository.removeAnnotations(TypeKey.parse(it.next())) || z) {
                    z = true;
                }
            }
            return z;
        }
    }

    private void writeDexCache(DexFileInputSource dexFileInputSource, File file) throws IOException {
        if (this.decompileOptions.noCache) {
            return;
        }
        dexFileInputSource.write(new File(new File(file, ".cache"), dexFileInputSource.getAlias()));
    }

    private File toOutDir(DexFileInputSource dexFileInputSource, File file) {
        int dexNumber = dexFileInputSource.getDexNumber();
        String str = "classes";
        if (dexNumber != 0) {
            str = "classes" + dexNumber;
        }
        File file2 = new File(toSmaliRoot(file), str);
        if (!file2.exists()) {
            file2.mkdirs();
        }
        return file2;
    }

    private File toSmaliRoot(File file) {
        return new File(file, DexDecoder.SMALI_DIRECTORY_NAME);
    }

    private DexBackedDexFile getInputDexFile(DexFileInputSource dexFileInputSource, BaksmaliOptions baksmaliOptions) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        dexFileInputSource.write(byteArrayOutputStream);
        byteArrayOutputStream.close();
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        int mapDexVersionToApi = VersionMap.mapDexVersionToApi(HeaderItem.getVersion(byteArray, 0));
        baksmaliOptions.apiLevel = mapDexVersionToApi;
        Opcodes opcodes = this.mCurrentOpcodes;
        if (opcodes == null || mapDexVersionToApi != opcodes.api) {
            opcodes = Opcodes.forApi(mapDexVersionToApi);
            this.mCurrentOpcodes = opcodes;
        }
        return new DexBackedDexFile(opcodes, byteArray);
    }

    public ResourceComment getComment() {
        ResourceComment resourceComment = this.mComment;
        if (resourceComment != null || this.tableBlock == null) {
            return resourceComment;
        }
        ResourceComment resourceComment2 = new ResourceComment(this.tableBlock);
        this.mComment = resourceComment2;
        return resourceComment2;
    }

    private SmaliWriterSetting getSmaliWriterSetting(DexClassRepository dexClassRepository) {
        SmaliWriterSetting smaliWriterSetting = getSmaliWriterSetting();
        if (!this.mDexForCommentLoaded) {
            smaliWriterSetting.clearClassComments();
            smaliWriterSetting.clearMethodComments();
            if (this.decompileOptions.containsCommentLevel(DecompileOptions.COMMENT_LEVEL_DETAIL)) {
                smaliWriterSetting.addClassComments(dexClassRepository);
                smaliWriterSetting.addMethodComments(dexClassRepository);
            }
        }
        return smaliWriterSetting;
    }

    public SmaliWriterSetting getSmaliWriterSetting() {
        if (this.smaliWriterSetting == null) {
            SmaliWriterSetting smaliWriterSetting = new SmaliWriterSetting();
            this.smaliWriterSetting = smaliWriterSetting;
            initializeSmaliWriterSetting(smaliWriterSetting);
        }
        return this.smaliWriterSetting;
    }

    private void initializeSmaliWriterSetting(SmaliWriterSetting smaliWriterSetting) {
        initializeSmaliComment(smaliWriterSetting);
        smaliWriterSetting.setLocalRegistersCount(!this.decompileOptions.smaliRegisters);
    }

    private void initializeSmaliComment(SmaliWriterSetting smaliWriterSetting) {
        if (this.decompileOptions.containsCommentLevel("off")) {
            smaliWriterSetting.setResourceIdComment((ResourceIdComment) null);
            smaliWriterSetting.clearClassComments();
            smaliWriterSetting.clearMethodComments();
            smaliWriterSetting.setEnableComments(false);
            return;
        }
        if (this.decompileOptions.containsCommentLevel(DecompileOptions.COMMENT_LEVEL_DETAIL)) {
            smaliWriterSetting.setEnableComments(true);
            TableBlock tableBlock = this.tableBlock;
            if (tableBlock != null) {
                smaliWriterSetting.setResourceIdComment(ResourceIdComment.m159of(tableBlock.pickOne(), Locale.getDefault()));
            }
        }
        if (this.decompileOptions.containsCommentLevel(DecompileOptions.COMMENT_LEVEL_FULL)) {
            smaliWriterSetting.setMaximumCommentLines(-1);
            smaliWriterSetting.setCommentUnicodeStrings(true);
        }
        if (this.decompileOptions.containsCommentLevel(DecompileOptions.COMMENT_LEVEL_DETAIL2)) {
            smaliWriterSetting.setCommentUnicodeStrings(true);
        }
    }

    private static boolean isDebugRemoved(DexClassRepository dexClassRepository) {
        Iterator items = dexClassRepository.getItems(SectionType.MAP_LIST);
        while (true) {
            if (!items.hasNext()) {
                break;
            }
            if (((MapList) items.next()).get(SectionType.DEBUG_INFO) != null) {
                if (dexClassRepository.getCount(SectionType.DEBUG_INFO) == 0) {
                    return true;
                }
            }
        }
        return false;
    }

    public void setApkLogger(APKLogger aPKLogger) {
        this.apkLogger = aPKLogger;
    }

    private void logMessage(String str) {
        APKLogger aPKLogger = this.apkLogger;
        if (aPKLogger != null) {
            aPKLogger.logMessage(str);
        }
    }
}
