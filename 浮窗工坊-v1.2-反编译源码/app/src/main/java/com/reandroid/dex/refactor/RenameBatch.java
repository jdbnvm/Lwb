package com.reandroid.dex.refactor;

import com.reandroid.dex.key.KeyPair;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliParser;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.InstanceIterator;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class RenameBatch implements SmaliFormat, SmaliParser, Iterable<Rename<?>> {
    private final ArrayCollection<Rename<?>> renameList = new ArrayCollection<>();

    public boolean isEmpty() {
        Iterator<Rename<?>> it = iterator();
        while (it.hasNext()) {
            if (!it.next().isEmpty()) {
                return false;
            }
        }
        return true;
    }

    public int size() {
        return this.renameList.size();
    }

    public Rename<?> get(int i) {
        return this.renameList.get(i);
    }

    public void add(Rename<?> rename) {
        if (rename == null || this.renameList.containsExact(rename)) {
            return;
        }
        this.renameList.add(rename);
    }

    public void addAll(Iterable<? extends Rename<?>> iterable) {
        if (iterable == null || iterable == this) {
            return;
        }
        addAll(iterable.iterator());
    }

    public void addAll(Iterator<? extends Rename<?>> it) {
        while (it.hasNext()) {
            add(it.next());
        }
    }

    @Override // java.lang.Iterable
    public Iterator<Rename<?>> iterator() {
        return this.renameList.clonedIterator();
    }

    static /* synthetic */ boolean lambda$iterator$0(SmaliDirective smaliDirective, Rename rename) {
        return rename.getSmaliDirective() == smaliDirective;
    }

    public Iterator<Rename<?>> iterator(final SmaliDirective smaliDirective) {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.refactor.RenameBatch$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return RenameBatch.lambda$iterator$0(SmaliDirective.this, (Rename) obj);
            }
        });
    }

    public <T extends Rename<?>> Iterator<T> iterator(Class<T> cls) {
        return InstanceIterator.m194of(iterator(), cls);
    }

    public <T extends Rename<?>> T getFirst(Class<T> cls) {
        return (T) CollectionUtil.getFirst(iterator(cls));
    }

    public void removeIf(Predicate<Rename<?>> predicate) {
        this.renameList.removeIf(predicate);
    }

    public void removeEmptyRenames() {
        removeIf(new Predicate() { // from class: com.reandroid.dex.refactor.RenameBatch$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((Rename) obj).isEmpty();
            }
        });
    }

    public int totalSize() {
        Iterator<Rename<?>> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().size();
        }
        return i;
    }

    public int totalLockedSize() {
        Iterator<Rename<?>> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().lockedSize();
        }
        return i;
    }

    public int sizeOf(SmaliDirective smaliDirective) {
        Iterator<Rename<?>> it = iterator(smaliDirective);
        int i = 0;
        while (it.hasNext()) {
            i += it.next().size();
        }
        return i;
    }

    public int sizeOfLocked(SmaliDirective smaliDirective) {
        Iterator<Rename<?>> it = iterator(smaliDirective);
        int i = 0;
        while (it.hasNext()) {
            i += it.next().lockedSize();
        }
        return i;
    }

    public RenameBatch merge() {
        RenameBatch renameBatch = new RenameBatch();
        renameBatch.add(getMerged(SmaliDirective.CLASS));
        renameBatch.add(getMerged(SmaliDirective.FIELD));
        renameBatch.add(getMerged(SmaliDirective.METHOD));
        renameBatch.removeEmptyRenames();
        return renameBatch;
    }

    public RenameBatch flip() {
        RenameBatch renameBatch = new RenameBatch();
        Iterator<Rename<?>> it = iterator();
        while (it.hasNext()) {
            Rename<?> flip = it.next().flip();
            renameBatch.apply(flip);
            renameBatch.add(flip);
        }
        return renameBatch.merge();
    }

    private Rename<?> getMerged(SmaliDirective smaliDirective) {
        Rename<?> createRename = RenameFactory.DEFAULT_FACTORY.createRename(smaliDirective);
        Iterator<Rename<?>> it = iterator(smaliDirective);
        while (it.hasNext()) {
            Iterator<KeyPair<?, ?>> it2 = it.next().toList().iterator();
            while (it2.hasNext()) {
                KeyPair<?, ?> merged = getMerged(smaliDirective, it2.next());
                if (!createRename.contains(merged)) {
                    createRename.add((KeyPair) ObjectsUtil.cast(merged));
                }
            }
        }
        return createRename;
    }

    private KeyPair<?, ?> getMerged(SmaliDirective smaliDirective, KeyPair<?, ?> keyPair) {
        Iterator<Rename<?>> it = iterator();
        while (it.hasNext()) {
            Rename<?> next = it.next();
            SmaliDirective smaliDirective2 = next.getSmaliDirective();
            if (smaliDirective != SmaliDirective.CLASS && smaliDirective2 == SmaliDirective.CLASS) {
                keyPair = next.apply(keyPair);
            }
            if (smaliDirective2 == smaliDirective) {
                keyPair = next.mergeRename((KeyPair) ObjectsUtil.cast(keyPair));
            }
        }
        return keyPair;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        if (isEmpty()) {
            return;
        }
        smaliWriter.appendComment("types = " + sizeOf(SmaliDirective.CLASS) + "/" + sizeOfLocked(SmaliDirective.CLASS));
        smaliWriter.appendComment("fields = " + sizeOf(SmaliDirective.FIELD) + "/" + sizeOfLocked(SmaliDirective.FIELD), false);
        smaliWriter.appendComment("methods = " + sizeOf(SmaliDirective.METHOD) + "/" + sizeOfLocked(SmaliDirective.METHOD), false);
        smaliWriter.newLine();
        Iterator<Rename<?>> it = iterator();
        while (it.hasNext()) {
            Rename<?> next = it.next();
            if (!next.isEmpty()) {
                next.append(smaliWriter);
                smaliWriter.newLine();
            }
        }
    }

    public int apply(DexClassRepository dexClassRepository) {
        Iterator<Rename<?>> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().apply(dexClassRepository);
        }
        return i;
    }

    public int apply(Rename<?> rename) {
        int i = 0;
        if (!isEmpty() && !rename.isEmpty()) {
            Iterator<Rename<?>> it = iterator();
            while (it.hasNext()) {
                i += it.next().apply(rename);
            }
        }
        return i;
    }

    public KeyPair<?, ?> apply(KeyPair<?, ?> keyPair) {
        Iterator<Rename<?>> it = iterator();
        while (it.hasNext()) {
            keyPair = it.next().apply(keyPair);
        }
        return keyPair;
    }

    @Override // com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        parse(null, null, smaliReader);
    }

    public void parse(DexClassRepository dexClassRepository, SmaliReader smaliReader) throws IOException {
        parse(null, dexClassRepository, smaliReader);
    }

    public void parse(RenameFactory renameFactory, DexClassRepository dexClassRepository, SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        while (!smaliReader.finished()) {
            add(Rename.read(renameFactory, dexClassRepository, smaliReader));
            smaliReader.skipWhitespacesOrComment();
        }
    }

    public void writeSmali(File file) throws IOException {
        SmaliWriter smaliWriter = new SmaliWriter();
        smaliWriter.setWriter(file);
        append(smaliWriter);
        smaliWriter.close();
    }

    public String toSmaliString() {
        return SmaliWriter.toStringSafe(this);
    }

    public String toString() {
        return "size=" + size() + ", types=" + sizeOf(SmaliDirective.CLASS) + "/" + sizeOfLocked(SmaliDirective.CLASS) + ", fields=" + sizeOf(SmaliDirective.FIELD) + "/" + sizeOfLocked(SmaliDirective.FIELD) + ", methods=" + sizeOf(SmaliDirective.METHOD) + "/" + sizeOfLocked(SmaliDirective.METHOD);
    }
}
