package com.reandroid.apkeditor.protect;

import com.reandroid.apk.ApkModule;
import com.reandroid.apk.DexFileInputSource;
import com.reandroid.archive.ByteInputSource;
import com.reandroid.archive.InputSource;
import com.reandroid.dex.model.DexClass;
import com.reandroid.dex.model.DexFile;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.FilterIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DexConfuser extends Confuser {
    private final ArrayCollection<DexConfuseTask> mTaskList;

    public DexConfuser(Protector protector, DexConfuseTask... dexConfuseTaskArr) {
        super(protector, "DexConfuser: ");
        this.mTaskList = new ArrayCollection<>(dexConfuseTaskArr);
    }

    public DexConfuser(Protector protector) {
        this(protector, new DexArrayPayloadConfuser().setLogger(protector), new DexStringFogger().setLogger(protector));
    }

    @Override // com.reandroid.apkeditor.protect.Confuser
    public void confuse() {
        if (!isEnabled()) {
            logMessage("Skip");
            return;
        }
        ApkModule apkModule = getApkModule();
        List<DexFileInputSource> listDexFiles = getApkModule().listDexFiles();
        if (listDexFiles.isEmpty()) {
            logMessage("Dex files not found");
            return;
        }
        logMessage("Confusing " + listDexFiles.size() + " dex files ...");
        Iterator<DexFileInputSource> it = listDexFiles.iterator();
        while (it.hasNext()) {
            InputSource confuse = confuse(it.next());
            if (confuse != null) {
                apkModule.add(confuse);
            }
        }
        Iterator<DexConfuseTask> it2 = getTasks().iterator();
        while (it2.hasNext()) {
            it2.next().logSummary();
        }
    }

    private InputSource confuse(InputSource inputSource) {
        ByteInputSource byteInputSource;
        logMessage(inputSource.getAlias());
        DexFile load = load(inputSource);
        if (confuse(load)) {
            byteInputSource = new ByteInputSource(save(load), inputSource.getAlias());
            byteInputSource.copyAttributes(inputSource);
        } else {
            byteInputSource = null;
        }
        load.close();
        return byteInputSource;
    }

    private byte[] save(DexFile dexFile) {
        dexFile.refresh();
        dexFile.shrink();
        dexFile.refreshFull();
        return dexFile.getBytes();
    }

    private boolean confuse(DexFile dexFile) {
        List<DexConfuseTask> tasks = getTasks();
        Iterator<DexClass> dexClasses = dexFile.getDexClasses();
        boolean z = false;
        while (dexClasses.hasNext()) {
            DexClass next = dexClasses.next();
            Iterator<DexConfuseTask> it = tasks.iterator();
            while (it.hasNext()) {
                if (it.next().apply(next)) {
                    z = true;
                }
            }
        }
        return z;
    }

    private DexFile load(InputSource inputSource) {
        try {
            DexFile read = DexFile.read(inputSource.openStream());
            read.setSimpleName(inputSource.getSimpleName());
            return read;
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    private int getLevel() {
        return getProtector().getOptions().dexLevel;
    }

    public Iterator<DexConfuseTask> getAllTasks() {
        return this.mTaskList.iterator();
    }

    public boolean isEnabled() {
        if (getLevel() <= 0) {
            return false;
        }
        return !getTasks().isEmpty();
    }

    public List<DexConfuseTask> getTasks() {
        final int level = getLevel();
        return CollectionUtil.toList(FilterIterator.m191of(getAllTasks(), new Predicate() { // from class: com.reandroid.apkeditor.protect.DexConfuser$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean isEnabled;
                isEnabled = ((DexConfuseTask) obj).isEnabled(level);
                return isEnabled;
            }
        }));
    }
}
