package org.p017jf.dexlib2.analysis;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.p017jf.dexlib2.DexFileFactory;
import org.p017jf.dexlib2.Opcodes;
import org.p017jf.dexlib2.analysis.ClassPathResolver;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.OatFile;
import org.p017jf.dexlib2.iface.MultiDexContainer;

/* loaded from: classes3.dex */
public class PathEntryLoader {
    Opcodes opcodes;
    final Set<File> loadedFiles = new HashSet();
    final List<ClassProvider> classProviders = new ArrayList(1);

    public Opcodes getOpcodes() {
        return this.opcodes;
    }

    public List<ClassProvider> getClassProviders() {
        return this.classProviders;
    }

    public PathEntryLoader(Opcodes opcodes) {
        this.opcodes = opcodes;
    }

    public List<ClassProvider> getResolvedClassProviders() {
        return this.classProviders;
    }

    public void loadEntry(File file, boolean z) throws IOException, NoDexException {
        if (this.loadedFiles.contains(file)) {
            return;
        }
        try {
            MultiDexContainer<? extends DexBackedDexFile> loadDexContainer = DexFileFactory.loadDexContainer(file, this.opcodes);
            List<String> dexEntryNames = loadDexContainer.getDexEntryNames();
            if (dexEntryNames.isEmpty()) {
                throw new NoDexException("%s contains no dex file", file);
            }
            this.loadedFiles.add(file);
            Iterator<String> it = dexEntryNames.iterator();
            while (it.hasNext()) {
                this.classProviders.add(new DexClassProvider(loadDexContainer.getEntry2(it.next()).getDexFile()));
            }
            if (z && (loadDexContainer instanceof OatFile)) {
                List<String> bootClassPath = ((OatFile) loadDexContainer).getBootClassPath();
                if (bootClassPath.isEmpty()) {
                    return;
                }
                try {
                    loadOatDependencies(file.getParentFile(), bootClassPath);
                } catch (ClassPathResolver.NotFoundException e) {
                    throw new ClassPathResolver.ResolveException(e, "Error while loading oat file %s", file);
                } catch (NoDexException e2) {
                    throw new ClassPathResolver.ResolveException(e2, "Error while loading dependencies for oat file %s", file);
                }
            }
        } catch (DexFileFactory.UnsupportedFileTypeException e3) {
            throw new ClassPathResolver.ResolveException(e3);
        }
    }

    private void loadOatDependencies(File file, List<String> list) throws IOException, NoDexException, ClassPathResolver.NotFoundException {
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            String filenameForOatDependency = getFilenameForOatDependency(it.next());
            File file2 = new File(file, filenameForOatDependency);
            if (!file2.exists()) {
                throw new ClassPathResolver.NotFoundException("Cannot find dependency %s in %s", filenameForOatDependency, file);
            }
            loadEntry(file2, false);
        }
    }

    private String getFilenameForOatDependency(String str) {
        String substring = str.substring(str.lastIndexOf(47) + 1);
        return substring.endsWith(".art") ? substring.substring(0, substring.length() - 4) + ".oat" : substring;
    }

    static class NoDexException extends Exception {
        public NoDexException(String str, Object... objArr) {
            super(String.format(str, objArr));
        }
    }
}
